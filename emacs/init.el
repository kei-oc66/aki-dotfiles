;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

; --- Transparency ---
(set-frame-parameter (selected-frame) 'alpha '(85 . 85))
(add-to-list 'default-frame-alist '(alpha . (85 . 85)))

;;; Remove GUI decorations globally
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(add-to-list 'default-frame-alist '(undecorated . t))

(setq ring-bell-function 'ignore)
(setq visible-bell nil)

;; --- Theme Configuration ---
(require 'doom-themes)
(load-theme 'doom-acario-dark t)
(require 'doom-modeline)
(doom-modeline-mode 1)
(display-time-mode 1)
(display-battery-mode 1)

(set-face-attribute 'default nil :family "ProFont IIx Nerd Font Mono" :height 150)

;; --- fido mode ---
(fido-mode 1)

;; --- tabs ---
(global-tab-line-mode 1)

(set-face-attribute 'tab-line nil
                    :background (doom-color 'bg-alt) :box nil)
(set-face-attribute 'tab-line-tab-inactive nil
                    :background (doom-color 'bg-alt)
                    :foreground (doom-color 'base5) :box nil)
(set-face-attribute 'tab-line-tab-current nil
                    :background (doom-color 'bg)
                    :foreground (doom-color 'blue)
                    :weight 'bold :box nil)

(global-set-key (kbd "s-k") 'tab-line-switch-to-next-tab)
(global-set-key (kbd "s-j") 'tab-line-switch-to-prev-tab)

(global-set-key (kbd "s-q") 'kill-current-buffer)

(require 'ansi-color)
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)

;; --- compile ---
(setq project-vc-extra-root-markers '("meson.build"))
(setq compile-command "meson compile -C out/build")
(setq prjectile-project-compilation-cmd "meson compile -C out/build")


(global-set-key (kbd "C-c c") #'project-compile)
(global-set-key (kbd "C-c r") #'recompile)
(global-set-key (kbd "C-c s") #'shell-command)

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

;; --- marginalia
(require 'marginalia)
(marginalia-mode 1)

;; --- Orderless ---
(require 'orderless)
(setq completion-styles '(orderless basic)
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
                           "-j=2"))))

(with-eval-after-load 'evil
  (evil-define-key 'normal eglot-mode-map (kbd "gd") 'xref-find-definitions)
  (evil-define-key 'normal eglot-mode-map (kbd "gD") 'eglot-find-declaration))

;; --- Flymake ---
(setq flymake-fringe-indicator-position nil)

(custom-set-faces
 '(flymake-error ((t (:underline (:style wave :color "red")))))
 '(flymake-warning ((t (:underline (:style wave :color "orange")))))
 '(flymake-note ((t (:underline (:style wave :color "cayan"))))))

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

;; --- Eat terminal ---
(require 'eat)
(add-hook 'eshell-load-hook #'eat-eshell-mode)

