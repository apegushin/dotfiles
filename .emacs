;;;;;;;;;;;;;;;;; general settings
; no menu bar
(menu-bar-mode -1)

; no tool bar
(tool-bar-mode -1)

; no scrollbars anywhere
(scroll-bar-mode -1)

; show column number in the status/powerline
(column-number-mode)

; show matching/unmatching parens
(show-paren-mode)
; TODO figure out how to change matching parens from making the line higher.
;(set-face-background 'show-paren-match "#ecf0f1")
;(set-face-foreground 'show-paren-match "#def")
;(set-face-attribute 'show-paren-match nil :weight 'normal)

; highlight the line I'm on
(global-hl-line-mode)

; follow symlinks without prompt
(setq vc-follow-symlinks t)

; show a single pixel fringe (border) around emacs windows
(fringe-mode 1)

; don't wrap lines
(setq-default truncate-lines 1)

;;;;;;;;;;;;; some of it is borrowed from
;;; https://github.com/nathantypanski/emacs.d/blob/master/config/my-core.el

; don't put intitial text in scratch buffer
(setq initial-scratch-message nil)

; hide startup messages
(setq inhibit-splash-screen t
      inhibit-startup-echo-area-message t
      inhibit-startup-message t)

; Only scroll one line when near the bottom of the screen
(setq scroll-conservatively 9999
      scroll-preserve-screen-position t)

; accept 'y' and 'n' for 'yes' and 'no' questions
(defalias 'yes-or-no-p 'y-or-n-p)

; UTF-8 everything
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)
(prefer-coding-system 'utf-8)

; one space after sentences,
(setq sentence-end-double-space nil)

; Display the current function name in the modeline.
(which-function-mode 0)

;;;;;;;;;;;;;;;;;;; ISILON specific settings
 (defun bsd-mode () (interactive)
   (c-set-style "bsd")
   (setq indent-tabs-mode t)
   (c-set-offset 'defun-block-intro 8)
   (c-set-offset 'statement-block-intro 8)
   (c-set-offset 'statement-case-intro 8)
   (c-set-offset 'substatement-open 4)
   (c-set-offset 'substatement 8)
   (c-set-offset 'inclass 8)
   (c-set-offset 'knr-argdecl-intro 0)
   (c-set-offset 'arglist-close 0)
   (c-set-offset 'arglist-cont-nonempty 4)
   (c-set-offset 'inline-open 0)
   (c-set-offset 'case-label 0)
   (c-set-offset 'statement-cont 4)
   (c-set-offset 'label 1)
   (setq c-cleanup-list
     (append c-cleanup-list
       (list 'brace-else-brace 'brace-elseif-brace)))
   (define-key c-mode-map "\C-m" 'newline-and-indent)
   (cscope-bind-keys))

 (add-hook 'c-mode-common-hook
 	    '(lambda() (progn
 		         (bsd-mode)
 		         (setq fill-column 78)
 		         (auto-fill-mode))))

;;;;;;;;;;;;;;;;;;; packages
(require 'package)

(package-initialize)
(setq package-enable-at-startup nil)

(setq package-archives '(("melpa" .     "http://melpa.milkbox.net/packages/")
                         ("org" .       "http://orgmode.org/elpa/")
                         ("gnu" .       "http://elpa.gnu.org/packages/")
			 ("marmalade" . "http://marmalade-repo.org/packages/")))

(unless (package-installed-p 'use-package)
    (package-refresh-contents)
    (package-install 'use-package))
(require 'use-package)

(require 'cl)

(use-package evil-leader
  :commands (evil-leader-mode)
  :ensure evil-leader
  :demand evil-leader
  :init
  (global-evil-leader-mode)
  :config
  (progn
    (evil-leader/set-leader "<SPC>")
    (evil-leader/set-key "w" 'save-buffer)
    (evil-leader/set-key "q" 'kill-buffer-and-window)
    (evil-leader/set-key "b" 'kill-buffer)
    (evil-leader/set-key "h" 'dired-jump)
    (evil-leader/set-key "v" 'split-window-right)
    (evil-leader/set-key "s" 'split-window-below)
    (evil-leader/set-key "e" 'pp-eval-last-sexp)
    (evil-leader/set-key "x" 'helm-M-x)
    (evil-leader/set-key "g" 'magit-status)
    (evil-leader/set-key "a" 'ag-git)
    (evil-leader/set-key "Q" 'evil-quit-all)
    (evil-leader/set-key "c" 'ace-jump-buffer)
    (evil-leader/set-key "j" 'ace-jump-mode)
    )
  )

(use-package highlight-chars
  :ensure highlight-chars
  :config
  (progn
    (add-hook 'c-mode-common-hook 'hc-highlight-tabs)
    (add-hook 'c-mode-common-hook 'hc-toggle-highlight-trailing-whitespace)
))

(use-package magit
  :ensure magit
  :config
  (progn
    (evil-set-initial-state 'magit-mode 'normal)
    (evil-set-initial-state 'magit-status-mode 'normal)
    (evil-set-initial-state 'magit-diff-mode 'normal)
    (evil-set-initial-state 'magit-log-mode 'normal)
    (evil-define-key 'normal magit-mode-map
        "j" 'magit-goto-next-section
        "k" 'magit-goto-previous-section)
    (evil-define-key 'normal magit-log-mode-map
        "j" 'magit-goto-next-section
        "k" 'magit-goto-previous-section)
    (evil-define-key 'normal magit-diff-mode-map
        "j" 'magit-goto-next-section
        "k" 'magit-goto-previous-section)))

(require 'evil-magit)

(require 'powerline)
; these colors follow this pallette - http://flatuicolors.com/
; borrow yellow, red and green from it for vim theme
(powerline-default-theme)
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(mode-line ((t (:foreground "#ecf0f1" :background "#34495e" :box nil))))
 '(mode-line-inactive ((t (:foreground "#ecf0f1" :background "#34495e" :box nil))))
 '(powerline-active1 ((t (:foreground "#ecf0f1" :background "#2980b9" :box nil))))
 '(powerline-active2 ((t (:foreground "#ecf0f1" :background "#16a085" :box nil))))
 '(powerline-inactive1 ((t (:foreground "#ecf0f1" :background "#34495e" :box nil))))
 '(powerline-inactive2 ((t (:foreground "#ecf0f1" :background "#34495e" :box nil)))))

(setq powerline-default-separator 'arrow-fade)

;;;;;;;;;;;;;;;;;;; functions to make fzf and ag work within local git repo

;; Functions to get the fuzzy directory location
(defun chomp (str)
  "Chomp leading and tailing whitespace from STR."
  (while (string-match "\\`\n+\\|^\\s-+\\|\\s-+$\\|\n+\\'"
                       str)
    (setq str (replace-match "" t t str)))
  str)

(defun get_git_dir ()
  "Gets the root directory of a git repo"
  (defvar gitout)
  (setq gitout (chomp (shell-command-to-string "git rev-parse --show-toplevel")))
  (if (file-exists-p gitout)
      gitout
    nil))

(defun get_fuzzy_dir ()
  "Gets the directory to start fuzzy file search from"
  (defvar gitout)
  (setq gitout (get_git_dir))
  (if (gitout)
      gitout
    "~/"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Functions to provide ag search with a default directory
(require 'ag)
(defun ag-git ()
  (interactive)
  (setq directory (get_git_dir))
  (if directory
      (setq string (read-from-minibuffer "Search string: "))
    (error "Cannot determine git directory"))
  (ag string directory))

(use-package evil
  :ensure evil
  :config
  (progn
    (evil-mode 1)
    (setq evil-want-C-u-scroll         t)
    (setq evil-want-C-w-in-emacs-state t)
    (setq evil-search-module           'isearch)
    (setq evil-magic                   'very-magic)
    (setq evil-want-fine-undo          t)
    (setq evil-want-change-word-to-end t)

    ; M-; to comment/uncomment line or visually selected lines of code
    (use-package evil-nerd-commenter
      :ensure evil-nerd-commenter
      :commands (evilnc-comment-or-uncomment-lines))

    ; go between any two matching tags
    (use-package evil-matchit
      :ensure evil-matchit
      :commands evilmi-jump-items
      :init
      (progn
        (setq global-evil-matchit-mode t)
        (define-key evil-normal-state-map "%" 'evilmi-jump-items)))

    ; use ysiw" to surround a word with " or do cs"' to change to '
    (use-package evil-surround
      :ensure evil-surround
      :config
      (progn
        (global-evil-surround-mode 1)))

    (evil-set-initial-state 'flycheck-error-list-mode 'normal)
    (evil-set-initial-state 'git-commit-mode 'insert)
    (evil-set-initial-state 'shell-mode 'emacs)
    (evil-set-initial-state 'esup-mode 'emacs)
    (evil-set-initial-state 'diff-mode 'emacs)
    (evil-set-initial-state 'term-mode 'emacs)
    (evil-set-initial-state 'multi-term-mode 'emacs)

    (use-package key-chord
      :ensure key-chord
      :config
      (progn
        (key-chord-mode 1)))

    ; vim-like key definitions
    (define-key evil-insert-state-map (kbd "<S-backspace>") 'backward-delete-char-untabify)
    (define-key evil-insert-state-map (kbd "<S-return>")    'electric-indent-just-newline)
    (define-key evil-normal-state-map (kbd "<S-return>")    'electric-indent-just-newline)

    ; map "jj" to <ESC>
    (setq key-chord-two-keys-delay 0.3)
    (key-chord-define evil-insert-state-map "jj" 'evil-normal-state)
    (key-chord-mode 1)
    ;(define-key evil-insert-state-map (kbd "jj")    'evil-force-normal-state)

    (define-key evil-normal-state-map (kbd "C-b")   'helm-buffers-list)

    (define-key evil-normal-state-map (kbd "C-q")   'universal-argument)

    (define-key evil-normal-state-map (kbd "C-h")   'evil-window-left)
    (define-key evil-normal-state-map (kbd "C-j")   'evil-window-down)
    (define-key evil-normal-state-map (kbd "C-k")   'evil-window-up)
    (define-key evil-normal-state-map (kbd "C-l")   'evil-window-right)

    ; map '-' to deleting an entire line
    (define-key evil-normal-state-map (kbd "-") (kbd "dd"))
    (define-key evil-normal-state-map (kbd "TAB") (kbd "%"))

    (define-key evil-normal-state-map "a"           'evil-append)
    (define-key evil-normal-state-map "A"           'evil-append-line)
    (define-key evil-normal-state-map "$"           'my-smart-end)
    (define-key evil-normal-state-map "0"           'my-smart-home)

    (define-key evil-motion-state-map "h"           'evil-backward-char)
    (define-key evil-motion-state-map "j"           'evil-next-visual-line)
    (define-key evil-motion-state-map "k"           'evil-previous-visual-line)
    (define-key evil-motion-state-map "l"           'evil-forward-char)
    (define-key evil-motion-state-map "$"           'evil-end-of-line)
    (define-key evil-motion-state-map "0"           'evil-beginning-of-line)

    (define-key evil-normal-state-map "/"           'evil-search-forward)
    (define-key evil-normal-state-map (kbd "SPC /") 'helm-swoop)
    (define-key evil-motion-state-map "/"           'evil-search-forward)
    (define-key evil-normal-state-map (kbd "Y") (kbd "y$"))
    ))

(use-package ag
  :ensure ag
  :commands (ag ag-mode ag-files ag-regexp)
  :init
  (progn
    (setq ag-highlight-search t)
    (setq ag-reuse-buffers t)
  )
  :config
  (progn
      (define-key ag-mode-map (kbd "k") 'nil)
      (evil-define-key 'normal ag-mode-map (kbd "k") 'nil)
      (evil-define-key 'motion ag-mode-map (kbd "k") 'compilation-previous-error)
      (evil-define-key 'motion ag-mode-map (kbd "j") 'compilation-next-error)
  ))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes (quote (flatui)))
 '(custom-safe-themes
   (quote
    ("3b24f986084001ae46aa29ca791d2bc7f005c5c939646d2b800143526ab4d323" default)))
 '(magit-commit-arguments (quote ("--verbose"))))

(require 'fill-column-indicator)
(setq-default fci-rule-column 80)
(setq fci-rule-color "#bdc3c7")
(add-hook 'after-change-major-mode-hook 'fci-mode)
