;;; .el --- -*- lexical-binding: t; -*-

;; Redirect native compilation cache and auto-saves away from ~/.emacs.d
(setq warning-minimum-level :error)
(setq user-emacs-directory (expand-file-name "~/.cache/emacs/"))
(setq inhibit-startup-screen t)

;; --- Transparency ---
(set-frame-parameter (selected-frame) 'alpha '(85 . 85))
(add-to-list 'default-frame-alist '(alpha . (85 . 85)))

;;; Remove GUI decorations globally
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

(setq ring-bell-function 'ignore)
(setq visible-bell nil)

(load-theme 'molokai t)

;; --- Modeline ---
(require 'doom-modeline)
(doom-modeline-mode 1)

(set-face-attribute 'default nil
                    :family "Mononoki Nerd Font Mono"
                    :height 190)

(setq create-lockfiles nil)

;; --- Fido mode ---
(electric-pair-mode 1)

;; --- Tabs ---
(global-tab-line-mode 1)

(defun my/update-tab-line-faces ()
  "Update tab-line colors to match the Molokai theme."
  (set-face-attribute 'tab-line nil
                      :background "#1B1D1E"
                      :foreground "#F8F8F2"
                      :box nil)

  (set-face-attribute 'tab-line-tab-inactive nil
                      :background "#272822"
                      :foreground "#75715E"
                      :box nil)

  (set-face-attribute 'tab-line-tab-current nil
                      :background "#1B1D1E"
                      :foreground "#A6E22E"
                      :weight 'bold
                      :box nil))

(add-hook 'enable-theme-functions
          (lambda (&rest _)
            (my/update-tab-line-faces)))

(my/update-tab-line-faces)

(global-set-key (kbd "s-k") #'tab-line-switch-to-next-tab)
(global-set-key (kbd "s-j") #'tab-line-switch-to-prev-tab)
(global-set-key (kbd "s-q") #'kill-current-buffer)

;; --- ANSI colors ---
(require 'ansi-color)
(add-hook 'compilation-filter-hook
          #'ansi-color-compilation-filter)

;; --- Compile ---
;; Default for Meson projects. Unreal projects override this in their ;; .dir-locals.el: ((nil . ((compile-command . "uebuild"))))
(setq project-vc-extra-root-markers '("meson.options" "*.uproject" "Makefile" "*.sln" ))
(setq compile-command "make")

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

;; Let SPC act as a leader key instead of a cursor motion
(define-key evil-motion-state-map (kbd "SPC") nil)

;; --- Which-key ---
(require 'which-key)
(which-key-mode 1)

;; --- Vertico ---
(require 'vertico)
(vertico-mode 1)

;; --- Marginalia ---
(require 'marginalia)
(marginalia-mode 1)

;; --- Orderless ---
(require 'orderless)

(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides
      '((file (styles partial-completion))))

;; --- Consult ---
(require 'consult)

(global-set-key (kbd "C-s") #'consult-line)
(global-set-key (kbd "C-x b") #'consult-buffer)
(global-set-key (kbd "M-y") #'consult-yank-pop)
(global-set-key (kbd "C-c h") #'consult-history)
(global-set-key (kbd "C-c m") #'consult-mode-command)
(global-set-key (kbd "C-c f") #'consult-find)
(global-set-key (kbd "C-c g") #'consult-ripgrep)

;; --- Misc ---
(require 'rainbow-delimiters)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)

(setq make-backup-files nil)

;; --- Nix ---
(require 'nix-mode)

(add-to-list 'auto-mode-alist
             '("\\.nix\\'" . nix-mode))

;; --- Envrc ---
(envrc-global-mode +1)

;; --- Eglot ---
(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)

(setq eglot-autoreconnect t)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode)
                 . ("clangd"
                    "--header-insertion=never"
                    "--background-index"
                    "--clang-tidy=false"
                    "-j=2"
		    "--pch-storage=disk"))))

(with-eval-after-load 'eglot
  (evil-define-key 'normal eglot-mode-map
    (kbd "gd") #'xref-find-definitions)

  (evil-define-key 'normal eglot-mode-map
    (kbd "gD") #'eglot-find-declaration))

(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-mode))

;; --- Flymake ---
(setq flymake-fringe-indicator-position nil)

(custom-set-faces
 '(flymake-error
   ((t (:underline (:style wave :color "red")))))
 '(flymake-warning
   ((t (:underline (:style wave :color "orange")))))
 '(flymake-note
   ((t (:underline (:style wave :color "cyan"))))))

;; --- Corfu ---
(require 'corfu)

(global-corfu-mode 1)

(setq corfu-auto t
      corfu-auto-delay 0.1
      corfu-auto-prefix 1)

(with-eval-after-load 'corfu
  (set-face-attribute 'corfu-default nil
                      :height 160
                      :background "#251D2F"
                      :foreground "#c4b8d3")

  (set-face-attribute 'corfu-current nil
                      :height 160
                      :background "#9783b1"
                      :foreground "#1A1521"
                      :weight 'bold)

  (set-face-attribute 'corfu-border nil
                      :background "#7A619A"))

;; --- Meson ---
(require 'meson-mode)

;; --- Haskell ---
(require 'haskell-mode)

(add-hook 'haskell-mode-hook #'eglot-ensure)

(add-hook 'haskell-mode-hook
          (lambda ()
            (add-hook 'before-save-hook
                      #'eglot-format-buffer nil t)))

;; --- Eat terminal ---
(require 'eat)

(add-hook 'eshell-load-hook #'eat-eshell-mode)

;; --- Windows ---
(winner-mode 1)

(with-eval-after-load 'ace-window
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)))

(defvar my/saved-window-config nil)

(defun my/toggle-maximize-window ()
  "Maximize the current window, or restore the previous layout."
  (interactive)
  (if (and my/saved-window-config (one-window-p))
      (progn
        (set-window-configuration my/saved-window-config)
        (setq my/saved-window-config nil))
    (setq my/saved-window-config
          (current-window-configuration))
    (delete-other-windows)))

(require 'avy)
(define-key evil-normal-state-map (kbd "s") #'avy-goto-char-timer)
(define-key evil-visual-state-map (kbd "s") #'avy-goto-char-timer)

(require 'evil-surround)
(global-evil-surround-mode 1)

(require 'evil-commentary)
(evil-commentary-mode 1)

;; --- Treemacs ---
;; Project root comes from project.el (see project-vc-extra-root-markers).
(with-eval-after-load 'treemacs
  (treemacs-filewatch-mode 1)
  (require 'treemacs-nerd-icons)
  (treemacs-load-theme "nerd-icons"))

;; --- Leader keys ---
(use-package general
  :config

  (general-create-definer my/leader
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC")

  (my/leader
    ;; Windows
    "w"   '(:ignore t :which-key "window")
    "w h" '(split-window-below :which-key "split horizontal")
    "w v" '(split-window-right :which-key "split vertical")
    "w w" '(ace-window :which-key "select window")
    "w o" '(my/toggle-maximize-window :which-key "maximize/restore")
    "w d" '(delete-window :which-key "close window")
    "w u" '(winner-undo :which-key "undo layout")

    ;; Toggle
    "t"   '(:ignore t :which-key "toggle")
    "t t" '(treemacs-add-and-display-current-project-exclusively
            :which-key "treemacs project")
    "t e" '(treemacs :which-key "toggle treemacs")))

;; --- C/C++ indentation ---
(defun my/cpp-tabs ()
  (setq-local indent-tabs-mode t
              tab-width 4
              c-basic-offset 4
              evil-shift-width 4)

  (c-set-offset 'innamespace 0)

  (add-hook 'before-save-hook
            (lambda ()
              (when (and (eglot-managed-p)
                         (locate-dominating-file default-directory ".clang-format"))
                (eglot-format-buffer)))
            nil t))

(add-hook 'c-mode-hook #'my/cpp-tabs)
(add-hook 'c++-mode-hook #'my/cpp-tabs)

;; --- C# ---
(add-hook 'csharp-mode-hook #'eglot-ensure)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((csharp-mode csharp-ts-mode)
                 . ("csharp-ls"))))
(add-hook 'csharp-ts-mode-hook #'eglot-ensure)

;; Stop neomacs from changing the cursor color by itself
(customize-set-variable 'neomacs-effect-cursor-color-cycle '(:enabled nil))

;; My cursor color for each Evil mode
(setq evil-normal-state-cursor   '("#9783b1" box)
      evil-insert-state-cursor   '("#A6E22E" (bar . 3))
      evil-visual-state-cursor   '("#FD971F" box)
      evil-replace-state-cursor  '("#F92672" (hbar . 3))
      evil-operator-state-cursor '("#9783b1" (hbar . 6))
      evil-motion-state-cursor   '("#9783b1" box)
      evil-emacs-state-cursor    '("#66D9EF" box))

;;; init.el ends here

