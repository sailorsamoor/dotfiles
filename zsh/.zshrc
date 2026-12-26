export PATH="/usr/local/bin:/usr/local/sbin:$HOME/.local/bin:$PATH"
export WORKON_HOME=$HOME/.virtualenvs
export PROJECT_HOME=$HOME/Devel

zsh_virtualenv_prompt() {
    # If not in a virtualenv, print nothing
    [[ "$VIRTUAL_ENV" == "" ]] && return

    # Distinguish between the shell where the virtualenv was activated
    # and its children
    local venv_name="${VIRTUAL_ENV##*/}"
    if typeset -f deactivate >/dev/null; then
        echo "[%F{green}${venv_name}%f] "
    else
        echo "<%F{green}${venv_name}%f> "
    fi
}

setopt PROMPT_SUBST PROMPT_PERCENT

# Display a "we are in a virtualenv" indicator that works in child shells too
VIRTUAL_ENV_DISABLE_PROMPT=1
RPS1='$(zsh_virtualenv_prompt)'
source /usr/local/bin/virtualenvwrapper.sh
export LANG=ru_RU.UTF-8
export LC_ALL=ru_RU.UTF-8
export MM_CHARSET=UTF-8
# ==============================================================================
# 1. ИСТОРИЯ И КОМАНДНАЯ СТРОКА
# ==============================================================================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

# Опции истории
setopt HIST_IGNORE_ALL_DUPS   # Не сохранять дубликаты
setopt HIST_REDUCE_BLANKS     # Удалять лишние пробелы
setopt SHARE_HISTORY          # Шарить историю между всеми вкладками терминала
setopt INC_APPEND_HISTORY     # Записывать историю сразу, не дожидаясь закрытия сессии

# ==============================================================================
# 2. НАСТРОЙКА КЛАВИАТУРЫ И АВТОДОПОЛНЕНИЯ
# ==============================================================================
# Включаем стандартное автодополнение Zsh
autoload -U compinit && compinit
zstyle ':completion:*' menu select # Включение выбора стрелочками

# Навигация по автодополнениям стрелочками
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-search

# ==============================================================================
# 3. УМНЫЕ АЛИАСЫ (Замена старого софта на новый)
# ==============================================================================
if (( $+commands[eza] )); then
    alias ls='eza --icons --git --group-directories-first'
    alias ll='eza -lbF --git --icons --group-directories-first'
    alias la='eza -lbia --git --icons --group-directories-first'
    alias lt='eza --tree --level=2 --icons'
fi

if (( $+commands[bat] )); then
    alias cat='bat --style=plain'
    alias preview='bat --style=numbers,changes,grid'
fi

# 1. Проверяем сам fzf
if (( $+commands[fzf] )); then
# Тут общие настройки fzf, которые работают всегда
      export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border"

# 2. А внутри проверяем, есть ли fd для ускорения поиска
      if (( $+commands[fd] )); then
             export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
             export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
      fi
fi

if (( $+commands[zoxide] )); then
    eval "$(zoxide init zsh)"
    alias cd="z" # Теперь вместо cd используем z для прыжков по истории
fi

if (( $+commands[rg] )); then
    alias grep='rg'
fi

# Системные алиасы быстрого реагирования
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias mkdir='mkdir -p'
alias path='echo $PATH | tr ":" "\n"' # Посмотреть PATH в столбик

# ==============================================================================
# 4. ПОДКЛЮЧЕНИЕ ПЛАГИНОВ (Укажи свои пути к склонированным репозиториям)
# ==============================================================================

# ==============================================================================
# НАСТРОЙКА АВТОДОПОЛНЕНИЯ И ПЛАГИНОВ
# ==============================================================================

# 1. Включаем встроенную систему автодополнения Zsh (complist)
autoload -U compinit && compinit
zmodload zsh/complist


# ==============================================================================
# PLUGINS
# ==============================================================================

# FZF shell integration
if (( $+commands[fzf] )); then
    eval "$(fzf --zsh)"
fi

# FZF-tab: после compinit
source ~/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh

# Preview configuration
if (( $+commands[eza] )); then
    zstyle ':fzf-tab:complete:cd:*' fzf-preview \
        'eza -1 --icons --color=always $realpath'
fi

if (( $+commands[bat] )); then
    zstyle ':fzf-tab:complete:cat:*' fzf-preview \
        'bat --style=plain --color=always $realpath'
fi

# Autosuggestions
source ~/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey '^ ' forward-word

# Syntax highlighting — строго последним
source ~/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh



# Включаем кэширование дополнений (критично для FreeBSD /usr/ports)
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.zsh/cache"

# Навигация в стандартном меню (если fzf отключен) с помощью стрелочек
zstyle ':completion:*' menu select

# Сортировка: сначала директории, потом файлы
zstyle ':completion:*' group-name ''
zstyle ':completion:*:*:-command-:*:' group-directories-first on

# ==============================================================================
# 2. ПОДКЛЮЧЕНИЕ ПЛАГИНОВ (Специфика FreeBSD)
# ==============================================================================

# Подключаем fzf-tab (ДОПОЛНЕНИЕ: должно загружаться ДО syntax-highlighting)
# Подключаем официальные скрипты клавиш fzf для FreeBSD

# Современная генерация биндингов fzf для Zsh
if (( $+commands[fzf] )); then
    eval "$(fzf --zsh)"
fi


if [[ -f ~/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh ]]; then
    source ~/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh
    
    # Тюнинг fzf-tab: показывать превью для команд и файлов
    zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --icons --color=always $realpath'
    zstyle ':fzf-tab:complete:cat:*' fzf-preview 'bat --style=plain --color=always $realpath'
    zstyle ':fzf-tab:complete:systemctl:*' fzf-preview 'echo "FreeBSD uses rc.d, not systemd!"' # Сисадминская шутка-напоминалка
fi

# Подключаем zsh-autosuggestions (подсказки из истории серого цвета)
if [[ -f /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    # Настройка: принимать подсказку по Ctrl+Space (или по стрелке вправо →)
    bindkey '^ ' forward-word
fi

# Подключаем zsh-syntax-highlighting (подсветка команд, строго ПОСЛЕДНИМ)
if [[ -f /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi   

export DEEPSEEK_API_KEY="sk-26c191d4f3ba4e22ae3426b9d8b53f98"

### User functions

# Перезапустить сервер Emacs одной командой
emacs-restart() {
    emacsclient --eval "(kill-emacs)" 2>/dev/null
    emacs --daemon
}

sertnum() {
	openssl x509 -in $1 -text -noout | grep Serial -A 1 | sed 's/://g'
}
# Быстрое подключение (t - в терминале, c - графическое окно)


add-alias-to-zsh() {
    if [[ -z "$1" ]]; then
        echo "Usage: add-alias-to-zsh 'alias key value'"
        return 1
    fi

    local zshrc="$HOME/.zshrc"
    cp "$zshrc" "${zshrc}.bak"

    [[ -s "$zshrc" && -n "$(tail -c 1 "$zshrc")" ]] && echo "" >> "$zshrc"
    RESULT=$(printf '%s' "$*" | sed -E 's/^([^[:blank:]]+)[[:blank:]]+(.*)/\1 "\2"/' | sed 's/[[:blank:]]/=/')
    printf "%s\n" "alias $RESULT" >> "$zshrc"
    source "$zshrc"

    echo "Добавлено в $zshrc: $*"
}

git-commit-m() {
	if [[ $ -eq 0 ]]; then
	    echo "Usage: git-commit-m <message>" >&2
	    exit 0
	fi
	git commit -m "$*"
}


alias et='emacsclient -t'
alias e='emacsclient -c -n -a -n ""'
alias sshws="ssh 192.168.1.51"
alias sshus="ssh sailorsamoor@192.168.1.70"
alias cpus="scp * sailorsamoor@192.168.1.70:/home/sailorsamoor/rag/bin/"
alias unzipall="for f in *.zip; do unzip "$f" -d "${f%.zip}"; done"
alias mv2bin="for f in  * ; do scp "$f" sailorsamoor@192.168.1.70:/home/sailorsamoor/rag/bin/; done"
alias mv2rag="for f in  * ; do scp "$f" sailorsamoor@192.168.1.70:/home/sailorsamoor/rag/; done"
alias pyx="chmod u+x ~/bin/*.py; chmod u+x ~/bin/*.sh"
alias gba="git branch -a"
alias gdp=~/bin/get_diff_projects.sh
alias aalias="add-alias-to-zsh"
alias ga.="git add ."
alias gds="/home/sailorsamoor/bin/git-dirty-status.sh"
