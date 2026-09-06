;; --- UI cleanup (GUI-only calls guarded, safe under -nox) ---
(when (display-graphic-p)
  (menu-bar-mode -1)
  (tool-bar-mode -1)
  (scroll-bar-mode -1)
  (set-face-attribute 'default nil :font "JetBrainsMono Nerd Font" :height 110))
(setq inhibit-startup-screen t)

;; --- Evil mode ---
(setq evil-want-keybinding nil)
(require 'evil)
(evil-mode 1)
(require 'evil-collection)
(evil-collection-init)

;; --- Which-key (shows keybinding hints) ---
(require 'which-key)
(which-key-mode)

;; --- Ivy/Counsel (fuzzy finder, like fzf inside Emacs) ---
(require 'ivy)
(ivy-mode 1)
(require 'counsel)
(counsel-mode 1)

;; --- Theme + modeline ---
(require 'doom-themes)
(load-theme 'doom-one t)
(require 'doom-modeline)
(doom-modeline-mode 1)

;; --- Misc ---
(require 'rainbow-delimiters)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)
(setq make-backup-files nil)
(global-display-line-numbers-mode 1)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("7de64ff2bb2f94d7679a7e9019e23c3bf1a6a04ba54341c36e7cf2d2e56e2bcc"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1"
     default)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
