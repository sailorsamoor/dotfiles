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
