;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

;; --- Removes decorations ---
(menu-bar-mode -1)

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
(load-theme 'doom-old-hope t)
(set-face-background 'default "#000000")
(set-face-background 'fringe "#000000")
(require 'doom-modeline)
(doom-modeline-mode 1)

;; --- Misc ---
(require 'rainbow-delimiters)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)
(setq make-backup-files nil)
(global-display-line-numbers-mode 1)

;; --- Nix ---
(require 'nix-mode)
(add-to-list 'auto-mode-alist '("\\.nix\\'" . nix-mode))
(add-hook 'nix-mode-hook
    (lambda ()
        (add-hook 'before-save-hook #'nix-format-buffer nil t)))
(setq nix-nixfmt-bin "nixfmt-wrapper")
