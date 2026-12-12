;;; init.el --- Personal Emacs configuration -*- lexical-binding: t; -*-

;; Подключаем систему управления пакетами.
(require 'package)

;; GNU ELPA — официальный репозиторий GNU Emacs.
(add-to-list 'package-archives
             '("gnu" . "https://elpa.gnu.org/packages/"))

;; MELPA — дополнительный репозиторий пакетов.
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))

;; Инициализируем систему пакетов.
(package-initialize)

;; use-package входит в GNU Emacs 31.1.
(require 'use-package)

;; Автоматическая установка отсутствующих пакетов.
(setq use-package-always-ensure t)

;; Vertico — вертикальное отображение вариантов автодополнения.
(use-package vertico
  :init
  (vertico-mode 1))

;; Marginalia — дополнительные пояснения к вариантам минибуфера.
(use-package marginalia
  :init
  (marginalia-mode 1))

;; Orderless — поиск по нескольким фрагментам в произвольном порядке.
(use-package orderless
  :init
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion)))))

;; Consult — расширенный поиск и навигация.
(use-package consult
  :bind
  ;; Поиск по содержимому текущего буфера.
  ("C-s" . consult-line)

  ;; Переключение между буферами.
  ("C-x b" . consult-buffer)

  ;; Поиск файлов в текущем каталоге.
  ("C-x C-f" . find-file))

;; Corfu — автодополнение непосредственно в буфере.

;; Markdown — режим редактирования Markdown-файлов.
(use-package markdown-mode
  :ensure t
  :mode
  ("\\.md\\'" . markdown-mode)
  ("\\.markdown\\'" . markdown-mode)
  :init
  ;; Включаем перенос длинных строк без изменения содержимого.
  (add-hook 'markdown-mode-hook #'visual-line-mode)

  :custom
  ;; Подсвечиваем блоки исходного кода.
  (markdown-fontify-code-blocks-natively t))


(use-package corfu
  :init
  ;; Включаем автодополнение.
  (global-corfu-mode 1)

  :custom
  ;; Показывать подсказки автоматически.
  (corfu-auto t)

  ;; Задержка перед показом подсказок.
  (corfu-auto-delay 0.2)

  ;; Минимальное количество символов для подсказок.
  (corfu-auto-prefix 2)

  ;; Максимальное количество вариантов.
  (corfu-count 10))

;; Русскоязычное окружение Emacs.
(set-language-environment "Russian")

;; Принудительно используем UTF-8.
(prefer-coding-system 'utf-8-unix)
(set-default-coding-systems 'utf-8-unix)

;; Кодировка терминала и клавиатуры.
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)


;; Hunspell — проверка орфографии.
(setq ispell-program-name "hunspell")

;; Используем русский и английский словари.
(setq ispell-local-dictionary "ru_RU")
(setq ispell-dictionary "ru_RU")

;; Доступные словари.
(setq ispell-hunspell-dict-paths-alist
      '(("ru_RU" "/usr/local/share/hunspell/ru_RU.dic")
        ("en_US" "/usr/local/share/hunspell/en_US.dic")))


;; Org Mode — система заметок и организации задач.
(use-package org
  :ensure nil

  :mode
  ("\\.org\\'" . org-mode)

  :init
  ;; Основной каталог Org-файлов.
  (setq org-directory "~/org/")

  ;; Включаем визуальный перенос длинных строк.
  (add-hook 'org-mode-hook #'visual-line-mode)

  :custom
  ;; Включаем структурированные отступы.
  (org-startup-indented t)

  ;; Скрываем маркеры форматирования.
  (org-hide-emphasis-markers t)

  ;; Состояния задач.
  (org-todo-keywords
   '((sequence "TODO(t)" "NEXT(n)" "WAIT(w)" "|" "DONE(d)" "CANCELLED(c)")))

  ;; Время завершения задачи записывается автоматически.
  (org-log-done 'time)

  ;; Каталоги и файлы для Org Agenda.
  (org-agenda-files (list org-directory)))

;; Вызов Org Agenda.
(global-set-key (kbd "C-c a") #'org-agenda)


;; Zsh — основная оболочка Emacs.
(setq shell-file-name "/usr/local/bin/zsh"
      explicit-shell-file-name "/usr/local/bin/zsh")

;; Запускаем интерактивный Zsh.
(setq explicit-zsh-args '("-i"))


;; Настройка хранения бэкапов и автосохранений в ~/tmp/
(let* ((base-tmp-dir (expand-file-name "~/tmp/"))
       (backup-dir   (expand-file-name "backups/" base-tmp-dir))
       (autosave-dir (expand-file-name "auto-saves/" base-tmp-dir)))

  ;; Проверяем наличие папок при запуске и создаём их, если они отсутствуют
  (unless (file-directory-p backup-dir)
    (make-directory backup-dir t))
  (unless (file-directory-p autosave-dir)
    (make-directory autosave-dir t))

  ;; Направляем резервные копии (file~) в ~/tmp/backups/
  (setq backup-directory-alist `((".*" . ,backup-dir)))

  ;; Направляем автосохранения (#file#) в ~/tmp/auto-saves/
  (setq auto-save-file-name-transforms `((".*" ,autosave-dir t))))

;; Защита симлинков (для GNU Stow) и управление версиями
(setq backup-by-copying t      ; Копировать содержимое, не разрывая симлинки
      delete-old-versions t    ; Удалять старые версии автоматически
      kept-new-versions 6      ; Хранить 6 последних бэкапов
      kept-old-versions 2      ; Хранить 2 первых бэкапа
      version-control t)       ; Включить нумерацию версий

;; Отключить lock-файлы (.#file) в рабочих каталогах
(setq create-lockfiles nil)

;; Запускаем сервер Emacs.
(require 'server)
(unless (server-running-p)
  (server-start))


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
