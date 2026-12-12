;;; early-init.el --- Early initialization -*- lexical-binding: t; -*-
;; Перемещаем системный site-lisp в конец load-path, 
;; чтобы встроенные модули Emacs имели более высокий приоритет
;; (let ((site-dir "/usr/local/share/emacs/site-lisp"))
;;  (when (member site-dir load-path)
;;     (setq load-path (append (delete site-dir load-path) (list site-dir)))))

