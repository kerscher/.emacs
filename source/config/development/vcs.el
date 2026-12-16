;;;; Git source control -*- lexical-binding: t; -*-

(require 'seq)
(require 'subr-x)

(declare-function magit-run-git-async "magit-process" (&rest args))

(defvar kerscher/vcs-dir "/opt/src/"
  "Root directory for clones made by `kerscher/vcs-clone'.")

(defun kerscher/vcs-clone (url &optional vcs-dir)
  "Clone Git URL into VCS-DIR under its host and repository path.
Accept git@HOST:PATH and https://HOST/PATH links and strip a trailing
.git from URL.  VCS-DIR defaults to `kerscher/vcs-dir'.
Return the asynchronous Git process."
  (interactive "sGit URL: ")
  (let ((url (string-remove-suffix ".git" url))
        (case-fold-search nil)
        (pattern (rx-let ((host (seq alnum (* (any alnum ".-"))))
                          (component (+ (not (any control space "/\\?#:")))))
                   (rx string-start
                       (or (seq "git@" (group-n 1 host) ":")
                           (seq "https://" (group-n 1 host)
                                (? ":" (+ digit)) "/"))
                       (group component (* "/" component)) string-end))))
    (save-match-data
      (unless (string-match pattern url)
        (user-error "Expected a git@HOST:PATH or https://HOST/PATH link"))
      (let* ((host (downcase (match-string 1 url)))
             (path (match-string 2 url))
             (directory (expand-file-name (concat host "/" path)
                                          (or vcs-dir kerscher/vcs-dir)))
             (parent (file-name-directory directory)))
        (when (seq-some (lambda (part) (member part '("." "..")))
                        (split-string path "/"))
          (user-error "Git URL contains a relative path component"))
        (require 'magit-process)
        (make-directory parent t)
        (let ((default-directory parent))
          (magit-run-git-async "clone" "--" url directory))))))

(defun kerscher/vcs ()
  (interactive)
  (use-package pinentry
    :config
    (pinentry-start))

  (use-package magit
    :bind (:map global-map ("C-." . magit-status))
    :config
    (use-package magit-lfs)
    :hook (magit-mode . turn-on-font-lock))

  (use-package git-timemachine)
  (use-package git-link)

  (use-package majutsu
    :vc (:url "https://github.com/0WD0/majutsu"
              :rev :newest)
    :bind (:map global-map ("s-." . majutsu))))

(kerscher/vcs)
