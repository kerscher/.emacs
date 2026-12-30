;; APLs -*- lexical-binding: t; -*-

(defun kerscher/APLs ()
  "Load APL-related languages"
  (interactive)
  (use-package uiua-ts-mode
	:mode "\\.ua\\'"
	:ensure t))
