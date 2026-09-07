;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

;; --- Removes decorations ---
(menu-bar-mode -1)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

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
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("bff7b12e47678c11d4ca664ef81e49c6bfaea997493de89bcd5b39ae24311242"
     "387f701b4e03c1628b2f193259f8c5b02c15e04d803e144c154ace1f8384909f"
     default)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
