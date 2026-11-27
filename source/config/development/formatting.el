;;;; Formatting and indentation -*- lexical-binding: t; -*-

(defun kerscher/formatting ()
  "Format buffers on save with 'apheleia' and detect indentation settings."
  (interactive)

  (use-package apheleia
    :config
    ;; Give both formatters the original input and discard failed output.
    (setf (alist-get 'go-format apheleia-formatters)
          '("sh" "-c" "goheresy < \"$1\" > \"$2\" || exec goimports < \"$1\" > \"$2\""
            "go-format" input output))
    (setf (alist-get 'go-mode apheleia-mode-alist) 'go-format)
    (setf (alist-get 'go-ts-mode apheleia-mode-alist) 'go-format)
    (setf (alist-get 'shfmt apheleia-formatters) '("shfmt"))
    (setf (alist-get 'sh-mode apheleia-mode-alist) 'shfmt)
    (setf (alist-get 'markdownfmt apheleia-formatters) '("markdownfmt"))
    (setf (alist-get 'markdown-ts-mode apheleia-mode-alist) 'markdownfmt)
    (apheleia-global-mode +1))

  (use-package editorconfig
    :config
    (editorconfig-mode 1))

  (use-package dtrt-indent
    :config
    (dtrt-indent-global-mode 1)))
