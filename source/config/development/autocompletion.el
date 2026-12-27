;;;; Autocompletion -*- lexical-binding: t; -*-

(defun kerscher/autocompletion ()
  (interactive)
  (setopt text-mode-ispell-word-completion nil)

  (use-package corfu
	:custom
	(corfu-cycle t)
	(corfu-auto t)
	(corfu-quit-no-match 'separator)
	(corfu-auto-delay 0)
	(corfu-auto-prefix 1)
	(corfu-popupinfo-delay 0.01)
	:init
	(global-corfu-mode)
	(corfu-history-mode)
	(corfu-popupinfo-mode))

  (use-package kind-icon
    :custom
    (kind-icon-default-face 'corfu-default) ;; Compute blended background correctly
    :config
    (add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter))
  
  (use-package cape
	:init
	(remove-hook 'completion-at-point-functions #'cape-keyword)
	(add-hook 'completion-at-point-functions #'cape-file)))

(kerscher/autocompletion)
