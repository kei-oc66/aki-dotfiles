;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

;; --- Removes decorations ---
(menu-bar-mode -1)

;; --- fido mode ---
(fido-mode 1)

;; --- ---
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; --- Evil mode ---
(setq evil-want-keybinding nil)
(require 'evil)
(evil-mode 1)
(require 'evil-collection)
(evil-collection-init)

;; --- Which-key ---
(require 'which-key)
(which-key-mode)

;; --- Ivy/Counsel ---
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

;; --- envrc ---
(envrc-global-mode +1)

;; --- eglot ---
(add-hook 'c-mode-hook 'eglot-ensure)
(add-hook 'c++-mode-hook 'eglot-ensure)
(setq eglot-autoreconnect t)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
    '((c-mode c++-mode) . ("clangd"
                            "--header-insertion=never"
                            "--background-index"
                            "--clang-tidy=false"
                            "-j=4"))))

(with-eval-after-load 'evil
  (evil-define-key 'normal eglot-mode-map (kbd "gd") 'xref-find-definitions)
  (evil-define-key 'normal eglot-mode-map (kbd "gD") 'eglot-find-declaration))

;; --- flymak ---
(setq flymake-fringe-indicator-position 'right-fringe)

;; --- corfu ---
(require 'corfu)
(require 'corfu-terminal)
(global-corfu-mode)
(unless (display-graphic-p)
  (corfu-terminal-mode +1))
(setq corfu-auto t
      corfu-auto-delay 0.1
      corfu-auto-prefix 1)
