;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

;; --- Font Configuration ---
(set-face-attribute 'default nil
                     :font "ProFont IIx Nerd Font Mono"
                     :height 150)
;; --- Transparency ---
(set-frame-parameter (selected-frame) 'alpha '(85 . 85))
(add-to-list 'default-frame-alist '(alpha . (85 . 85)))

;; --- Remove all GUI decorations ---
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq default-frame-alist '((undecorated . t)))

(setq ring-bell-function 'ignore)
(setq visible-bell nil)

;; --- Theme Configuration ---
(require 'doom-themes)
(load-theme 'doom-acario-dark t)
(require 'doom-modeline)
(doom-modeline-mode 1)
(display-time-mode 1)
(display-battery-mode 1)

;; --- fido mode ---
(fido-mode 1)

;; --- Line numbers ---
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

;; --- Vertico ---
(require 'vertico)
(vertico-mode 1)

;; --- Workspace ---
(require 'persp-mode)
(persp-mode +1)

(define-prefix-command 'my-workspace-map)
(global-set-key (kbd "C-c w") 'my-workspace-map)

;; Bind actions under the C-c w prefix
(define-key my-workspace-map (kbd "c") 'persp-switch)     ;; Create / switch to a workspace
(define-key my-workspace-map (kbd "s") 'persp-switch)     ;; Switch workspace
(define-key my-workspace-map (kbd "k") 'persp-kill)       ;; Delete/kill a workspace
(define-key my-workspace-map (kbd "n") 'persp-next)       ;; Go to next workspace
(define-key my-workspace-map (kbd "p") 'persp-prev)       ;; Go to previous workspace
(define-key my-workspace-map (kbd "r") 'persp-rename)     ;; Rename current workspace

;; --- marginalia
(require 'marginalia)
(marginalia-mode 1)

;; --- Orderless ---
(require 'orderless)
(setq completion-styless '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides '((file(styles partial-completion)))
      )

;; --- Consult Setup ---
(require 'consult)

;; Optionally, add convenient keybindings for Consult search commands
(global-set-key (kbd "C-s") 'consult-line)          ;; Search current buffer (like swiper)
(global-set-key (kbd "C-x b") 'consult-buffer)      ;; Switch buffers with previews
(global-set-key (kbd "M-y") 'consult-yank-pop)      ;; Browse kill ring
(global-set-key (kbd "C-c h") 'consult-history)     ;; Command history
(global-set-key (kbd "C-c m") 'consult-mode-command);; Run command based on major mode

;; For searching project files or grep (if using project.el)
(global-set-key (kbd "C-c f") 'consult-find)
(global-set-key (kbd "C-c g") 'consult-ripgrep)

;; --- Misc ---
(require 'rainbow-delimiters)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)
(setq make-backup-files nil)

;; --- Nix ---
(require 'nix-mode)
(add-to-list 'auto-mode-alist '("\\.nix\\'" . nix-mode))
(add-hook 'nix-mode-hook
    (lambda ()
        (add-hook 'before-save-hook #'nix-format-buffer nil t)))
(setq nix-nixfmt-bin "nixfmt-wrapper")

;; --- Envrc ---
(envrc-global-mode +1)

;; --- Eglot ---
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

;; --- Flymake ---
(setq flymake-fringe-indicator-position nil)

(custom-set-faces
 '(flymake-error ((t (:background "#3a1414" :underline t))))
 '(flymake-warning ((t (:background "#3a3414" :underline t))))
 '(flymake-note ((t (:background "#142a3a" :underline t)))))

;; --- Corfu ---
(require 'corfu)
(global-corfu-mode 1)
(setq corfu-auto t
      corfu-auto-delay 0.1
      corfu-auto-prefix 1)

;; --- Meson ---
(require 'meson-mode)

;; --- Haskell ---
(require 'haskell-mode)
(add-hook 'haskell-mode-hook #'eglot-ensure)

(add-hook 'haskell-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'eglot-format-buffer nil t)))
