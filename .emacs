;; general settings
; TODO need to make sure flatui theme is installed from melpa or gnu
;(load-theme 'flatui)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(column-number-mode)
(show-paren-mode)
(global-hl-line-mode)
(fringe-mode 1)
(setq-default truncate-lines 1)

;; packages
(require 'package)

(package-initialize)
(setq package-enable-at-startup nil)

(setq package-archives '(("melpa" . "http://melpa.milkbox.net/packages/")
                         ("org" . "http://orgmode.org/elpa/")
                         ("gnu" . "http://elpa.gnu.org/packages/")
			 ("marmalade" . "http://marmalade-repo.org/packages/")))

(unless (package-installed-p 'use-package)
    (package-refresh-contents)
    (package-install 'use-package))
(require 'use-package)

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
        )
      )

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

(require 'evil)
(evil-mode 1)

(require 'evil-magit)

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

(require 'fill-column-indicator)
(setq-default fci-rule-column 80)
(setq fci-rule-color "gray")
(add-hook 'after-change-major-mode-hook 'fci-mode)

; key mappings
(define-key evil-insert-state-map (kbd "jj") 'evil-force-normal-state)

(define-key evil-normal-state-map (kbd "C-b") 'helm-buffers-list)

; move between windows using ctrl+vim movement keys
(define-key evil-normal-state-map (kbd "C-h") 'evil-window-left)
(define-key evil-normal-state-map (kbd "C-j") 'evil-window-down)
(define-key evil-normal-state-map (kbd "C-k") 'evil-window-up)
(define-key evil-normal-state-map (kbd "C-l") 'evil-window-right)
