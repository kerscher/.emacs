;; User interface theme -*- lexical-binding: t; -*-

(defun kerscher/theme/set-ui-defaults ()
  (column-number-mode t)
  (customize-set-variable 'inhibit-startup-screen t)
  (customize-set-variable 'initial-buffer-choice t)
  (electric-pair-mode 1)
  (line-number-mode t)
  (unless (eq system-type 'darwin)
    (menu-bar-mode 0))
  (put 'upcase-region 'disabled nil)
  (put 'downcase-region 'disabled nil)
  (scroll-bar-mode 0)
  (setq-default tab-width 4)
  (setq frame-title-format "emacs")
  (show-paren-mode 1)
  (tool-bar-mode 0)
  (blink-cursor-mode 0))

(defun kerscher/theme/set-default-font-family (frame)
  (when (display-graphic-p frame)
    (let ((families (font-family-list frame)))
      (set-face-attribute 'default frame :family
                          (cond
                           ((member "PragmataPro Mono Liga" families)
                            "PragmataPro Mono Liga")
                           ((member "Iosevka" families) "Iosevka")
                           (t "Monospace"))))))

(add-hook 'after-make-frame-functions #'kerscher/theme/set-default-font-family)

(defun kerscher/theme/set-default-font-face-height (&optional height)
  (put 'kerscher/theme/set-default-font-face-height
       'initial-height
       160)
  (let ((height (or
                 height
                 (get 'kerscher/theme/set-default-font-face-height
                      'initial-height))))
    (set-face-attribute 'default nil
                        :inherit nil
                        :box nil
                        :strike-through nil
                        :overline nil
                        :underline nil
                        :slant 'normal
                        :weight 'normal
                        :height height
                        :width 'normal)
	(mapc #'kerscher/theme/set-default-font-family (frame-list))
	(set-face-attribute 'variable-pitch nil
						:family "Helvetica"
						:height height)
	))

(defun kerscher/theme/toggle-pair-programming ()
  (interactive)
  (if (get 'kerscher/theme/toggle-pair-programming 'enabled)
      (progn
        (kerscher/theme/set-default-font-face-height)
        (put 'kerscher/theme/toggle-pair-programming 'enabled nil))
    (progn
      (kerscher/theme/set-default-font-face-height
       (* 2 (get
             'kerscher/theme/set-default-font-face-height
             'initial-height)))
      (put 'kerscher/theme/toggle-pair-programming 'enabled t))))

(defun kerscher/theme/disable-bold-and-italic ()
  (interactive)
  (set-face-bold-p 'bold nil)
  (set-face-italic 'italic nil)
  (mapc
   (lambda (face)
     (set-face-attribute
      face nil
      :weight 'normal
      :underline nil
      :italic nil))
   (face-list)))

(defun kerscher/theme/colour-delimiters ()
  (interactive)

  ;; Colour nested delimiters differently
  (use-package rainbow-delimiters
    :ensure t
    :init (add-hook 'prog-mode-hook 'rainbow-delimiters-mode))

  ;; Colour matching delimiters
  (setq show-paren-delay 0)
  (show-paren-mode 1)

  (require 'paren)
  (set-face-background 'show-paren-match (face-background 'default))
  (set-face-foreground 'show-paren-match "#def")
  (set-face-attribute 'show-paren-match nil :weight 'extra-bold))

(defun kerscher/theme/enable-ligatures ()
  (interactive)
  (use-package ligature
	:init
	;; Default OpenType calt ligatures in PragmataPro Mono Liga 0.903.
	(ligature-set-ligatures
	 'prog-mode
	 '("!=" "!=<" "!==" "!≡" "!≡≡"
	   "##" "#(" "#?" "#[" "#_" "#_(" "#{"
	   "$>"
	   "%="
	   "&%" "&&" "&&&" "&+" "&-" "&/" "&="
	   "(|"
	   "*>"
	   "++" "+++" "++=" "+=" "+>"
	   "- [ ]" "- [-]" "- [V]" "- [X]" "- [v]" "- [x]" "-+-" "--" "---"
	   "--->" "-->" "-<" "-<-" "-<<" "-<|" "-=" "->" "->-" "->>" "-\\/" "-|"
	   "-|:" "-|>" "-||" "-\u00a0[ ]" "-\u00a0[-]" "-\u00a0[V]" "-\u00a0[X]"
	   "-\u00a0[v]" "-\u00a0[x]"
	   ".="
	   "/-:" "/-<" "/->" "/-\\" "//=" "/=" "/=:" "/=<" "/==" "/=>" "/=≡"
	   "/≡=" "/≡≡"
	   ":-/" ":-\\" ":-|" ":=" ":=/" ":=>" ":=\\" ":=|" ":|-" ":|=" ":≡"
	   ";;" ";;;" ";;;;" ";;;;;"
	   "<!--" "<!---" "<!>" "<\">" "<#>" "<$" "<$>" "<%>" "<&>" "<*" "<**>"
	   "<*>" "<+" "<+>" "<-" "<--" "<---" "<--->" "<-->" "<-/" "<-<" "<->"
	   "<-\\" "<.>" "</>" "<:>" "<<-" "<<<=" "<<=" "<<==" "<<^" "<<|" "<<~"
	   "<=" "<=/" "<=<" "<==" "<==>" "<=>" "<=\\" "<>" "<?>" "<@>" "<\\>"
	   "<^>" "<|" "<|-" "<|>" "<||" "<~" "<~<" "<~>" "<~~"
	   "=!=" "=/<" "=/=" "=<" "=<<" "=<=" "=<|" "==" "==:" "==<" "===" "==>"
	   "==>>" "=>" "=>:" "=>=" "=>>" "=>>>" "=|" "=|:" "=|=" "=||" "=~" "=~="
	   ">!=" ">-" ">-/" ">->" ">-\\" ">-|" ">/=" ">=" ">=/" ">==" ">=>"
	   ">=\\" ">=|" ">>-" ">>=" ">>^" ">>|" ">λ="
	   "?."
	   "NB!" "Nb!"
	   "[[" "[|"
	   "\\-/" "\\-:" "\\-<" "\\->" "\\/-" "\\=" "\\=:" "\\=<" "\\==" "\\=>"
	   "\\_"
	   "]]"
	   "^<<" "^=" "^>>"
	   "_|_"
	   "nB!" "nb!"
	   "{|"
	   "|)" "|+|" "|-" "|--<" "|-->" "|-:" "|-<" "|->" "|<<" "|=" "|=:" "|=<"
	   "|==<" "|==>" "|=>" "|>" "|>-" "|>=" "|>>" "|]" "||-" "||=" "||>" "|}"
	   "~=" "~>" "~>>" "~~>"
	   "↖↗"
	   "↗↖"
	   "↘↙"
	   "↙↘"
	   "≡!≡" "≡/" "≡/≡" "≡:≡" "≡≡" "≡≡≡"))
	(global-ligature-mode 't)))

(defun kerscher/theme/reset ()
  (interactive)
  
  (kerscher/theme/set-ui-defaults)
  (kerscher/theme/set-default-font-face-height)
  (kerscher/theme/enable-ligatures)
  (global-font-lock-mode 0)
  (kerscher/theme/disable-bold-and-italic)
  (kerscher/theme/colour-delimiters))

(defun kerscher/theme/load (variant)
  (kerscher/package-vc-ensure
   'almost-mono-themes
   "https://github.com/kerscher-comcarde/almost-mono-themes")
  (use-package almost-mono-themes
    :ensure nil)

  (pcase variant
    ("cream" (progn
			   (mapc #'disable-theme custom-enabled-themes)
			   (load-theme 'almost-mono-cream t)
			   (use-package acme-theme
				 :ensure t
				 :config
				 (load-theme 'acme t))))
    ("dark" (progn
			  (mapc #'disable-theme custom-enabled-themes)
			  (mapc (lambda (f)
					  (set-face-background f "black")
					  (set-face-foreground f "gray"))
					'(default
					  speedbar-directory-face
					  speedbar-file-face
					  speedbar-highlight-face
					  speedbar-selected-face
					  speedbar-separator-face
					  speedbar-button-face
					  speedbar-tag-face
					  fringe))
			  (use-package tao-theme
				:config (load-theme 'tao-yin t))
			  (set-face-background 'default "black")))
	("white" (progn
			   (mapc #'disable-theme custom-enabled-themes)
			   (use-package tao-theme
				 :config (load-theme 'tao-yang t))))
    (_ (kerscher/theme/load "cream"))))

(kerscher/theme/load "dark")
(kerscher/theme/reset)
