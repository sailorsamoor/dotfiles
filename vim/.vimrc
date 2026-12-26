" =============================================================================
" Vim 9.2 — FreeBSD workstation
" =============================================================================

set nocompatible

" --- Encoding and locale ----------------------------------------------------
set encoding=utf-8
set fileencoding=utf-8
set fileencodings=ucs-bom,utf-8
set fileformat=unix
set fileformats=unix,dos,mac

" --- Interface --------------------------------------------------------------
syntax enable
set termguicolors
set background=dark
set number
set relativenumber
set cursorline
set signcolumn=yes
set ruler
set showcmd
set showmode
set laststatus=2
set title
set scrolloff=5
set sidescrolloff=5
set splitright
set splitbelow
set mouse=a

" --- Indentation ------------------------------------------------------------
set autoindent
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set shiftround

filetype plugin indent on

" --- Search -----------------------------------------------------------------
set ignorecase
set smartcase
set incsearch
set hlsearch

" --- Completion -------------------------------------------------------------
set wildmenu
set wildmode=longest:full,full
set completeopt=menuone,noselect

" --- Editing ----------------------------------------------------------------
set hidden
set backspace=indent,eol,start
set undofile
set undodir=$HOME/.vim/undo//
set autoread
set confirm
set nowrap
set virtualedit=

" --- Files and backups ------------------------------------------------------
set backup
set writebackup
set backupdir=$HOME/.vim/backup//
set directory=$HOME/.vim/swap//

" Create required directories
if !isdirectory(expand('~/.vim/undo'))
    call mkdir(expand('~/.vim/undo'), 'p', 0700)
endif

if !isdirectory(expand('~/.vim/backup'))
    call mkdir(expand('~/.vim/backup'), 'p', 0700)
endif

if !isdirectory(expand('~/.vim/swap'))
    call mkdir(expand('~/.vim/swap'), 'p', 0700)
endif

" --- External tools ---------------------------------------------------------
if executable('rg')
    set grepprg=rg\ --vimgrep\ --smart-case
    set grepformat=%f:%l:%c:%m
endif

" --- Key mappings -----------------------------------------------------------
let mapleader = " "

nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>h :nohlsearch<CR>
nnoremap <leader>n :set relativenumber!<CR>

" Better window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" --- Filetype-specific indentation ------------------------------------------
autocmd FileType yaml setlocal shiftwidth=2 tabstop=2 softtabstop=2
autocmd FileType make setlocal noexpandtab
autocmd FileType python setlocal shiftwidth=4 tabstop=4 softtabstop=4

" =============================================================================
" FZF integration
" =============================================================================

" Используем fd для поиска файлов
let $FZF_DEFAULT_COMMAND =
    \ 'fd --type f --hidden --follow --exclude .git'

" Поиск файлов
nnoremap <leader>f :Files<CR>

" Поиск открытых буферов
nnoremap <leader>b :Buffers<CR>

" Поиск текста через ripgrep
nnoremap <leader>r :Rg<CR>

" История файлов
nnoremap <leader>h :History<CR>

nnoremap <leader>/
    \ :nohlsearch<CR>" =============================================================================
" End of configuration
" =============================================================================
"


