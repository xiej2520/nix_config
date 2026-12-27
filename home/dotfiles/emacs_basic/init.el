;; Set up package.el to work with MELPA
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(unless package-archive-contents (package-refresh-contents))
(setq use-package-always-ensure t)

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file t)

(use-package evil
  :init
  (setq evil-want-keybinding nil
        evil-undo-system 'undo-redo
        evil-shift-width 2
        evil-want-C-u-scroll t
        evil-want-Y-yank-to-eol t
        evil-split-window-below t
        evil-vsplit-window-right t
  )
  :config (evil-mode 1))

(use-package emacs
  :init
  ;; utf-8 everywhere
  (set-language-environment "UTF-8")

  ;; To change indent for current file: M-: (setq-local tab-width 4 evil-shift-width 4)
  ;; Automatic indent also needs the mode's own variable, e.g. c-basic-offset in java-mode
  ;; spaces instead of tabs
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 2)

  (setq mode-require-final-newline nil)
  (setq scroll-margin 4 scroll-conservatively 101)
  ;; full tree-sitter highlighting (function calls, properties, operators), like Doom
  (setq treesit-font-lock-level 4)
  (global-hl-line-mode 1)
  (global-display-line-numbers-mode 1)
  (electric-pair-mode 1)

  (add-to-list 'default-frame-alist '(font . "IosevkaLegible-12"))
  (load-theme 'prismatic-pink t)
  ; don't create backups next to the symlink target
  (setq backup-directory-alist `(("." . ,(locate-user-emacs-file "backups")))
        vc-follow-symlinks t
        create-lockfiles nil)
)

(use-package doom-themes
  :custom
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  :config
  ;(load-theme 'doom-laserwave t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(use-package doom-modeline
  :init (doom-modeline-mode 1))

(use-package which-key
  :ensure nil
  :custom
  (which-key-idle-delay 0.5)
  :config
  (which-key-mode))

(use-package general
  :config
  (general-create-definer leader-keys
    :states '(normal insert visual emacs)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC")

  (leader-keys
    ":" '(execute-extended-command :which-key "M-x")
    "r" '(restart-emacs :which-key "restart emacs")

    ;; Buffer
    "b" '(:ignore t :which-key "buffer")
    ;; Don't show an error because SPC b ESC is undefined, just abort
    "b <escape>" '(keyboard-escape-quit :which-key t)
    "bd"  'kill-current-buffer
    )

  (general-define-key
    :states 'normal
    :keymaps 'prog-mode-map
    "<tab>" #'evil-shift-right-line
    "<backtab>" #'evil-shift-left-line)
  (general-define-key
    :states 'insert
    :keymaps 'prog-mode-map
    "<tab>" #'tab-to-tab-stop
    "<backtab>" #'evil-shift-left-line)
  (general-define-key
    :states 'visual
    :keymaps 'prog-mode-map
    "<tab>" ">gv"
    "<backtab>" "<gv")

  (general-define-key
    :states '(normal visual motion)
    :keymaps 'override
    "C-h" #'evil-window-left
    "C-j" #'evil-window-down
    "C-k" #'evil-window-up
    "C-l" #'evil-window-right)
)

;; Select all with Ctrl+A in normal/visual/insert modes
(defun my/select-all ()
  (interactive)
  (evil-visual-select (point-min) (point-max) 'line)
)
(general-define-key
  :states '(normal visual insert)
  "C-a" #'my/select-all)

;; Don't lowercase the selection by accident, use gu
(general-define-key
  :states 'visual
  "u" #'ignore)

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package whitespace
  :ensure nil
  :init
  (setq whitespace-global-modes '(prog-mode conf-mode markdown-mode org-mode))
  :config
  (setq whitespace-style '(face spaces space-mark tabs tab-mark trailing newline newline-mark)
        whitespace-display-mappings
        '((space-mark ?\s [?·] [?.])
          (space-mark ?\u00A0 [?¤] [?_])
          (tab-mark ?\t [?› ?\t] [?> ?\t])
          (newline-mark ?\n [?¬ ?\n] [?$ ?\n])
        )
  )
  (global-whitespace-mode 1)
)

(with-eval-after-load 'org
  (setq org-startup-indented nil
        org-hide-leading-stars nil
        org-link-descriptive nil
  )
)

(use-package magit
  :general
  (leader-keys
    "g" '(:ignore t :which-key "git")
    "g <escape>" '(keyboard-escape-quit :which-key t)
    "g g" '(magit-status :which-key "status"))
  (general-def transient-map
    "<escape>" #'transient-quit-one))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(use-package evil-org
  :after org
  :hook (org-mode . evil-org-mode)
  :init
  ;; `o'/`O' on a list item start a sibling item
  (setq evil-org-special-o/O '(table-row item))
  :config
  (require 'evil-org-agenda)
  (evil-org-agenda-set-keys)
)

(use-package vterm
  :ensure nil
  :custom (vterm-shell "fish")
  :hook (vterm-mode . (lambda () (display-line-numbers-mode -1)))
  :general
  ;; Make insert mode behave like a regular terminal and pass through these keybinds
  ;; Add C-<escape> keybind to return to evil normal state
  (general-define-key
    :states 'insert
    :keymaps 'vterm-mode-map
    "C-c"        #'vterm--self-insert
    "C-x"        #'vterm--self-insert
    "C-h"        #'vterm--self-insert
    "C-g"        #'vterm--self-insert
    "<escape>"   #'vterm--self-insert
    "C-<escape>" #'evil-normal-state
  )
)

(use-package vterm-toggle
  :general
  (leader-keys
    "o" '(:ignore t :which-key "open")
    "o t" '(vterm-toggle :which-key "terminal")))

(use-package treemacs
  :general
  (leader-keys
    "e" '(treemacs-add-and-display-current-project-exclusively :which-key "file tree"))
  :hook (treemacs-mode . (lambda () (display-line-numbers-mode -1)))
  :config
  (treemacs-follow-mode 1)
  (treemacs-project-follow-mode 1)
)

(use-package treemacs-evil
  :after (treemacs evil)
)

(use-package treemacs-nerd-icons
  :after treemacs
  :config
  (treemacs-load-theme "nerd-icons")
)

;; Enable mouse in all terminals (zellij)
(add-hook 'tty-setup-hook #'xterm-mouse-mode)

;; Terminal Emacs: bar cursor in insert state and system clipboard (wl-copy),
;; like Doom's :os tty module
(use-package evil-terminal-cursor-changer
  :hook (tty-setup . evil-terminal-cursor-changer-activate)
)
(use-package xclip
  :hook (tty-setup . xclip-mode)
)

(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))

(defun indent-4 ()
  (setq-local tab-width 4
              evil-shift-width 4))
(add-hook 'rust-ts-mode-hook #'indent-4)
(add-hook 'python-mode-hook #'indent-4)
(add-hook 'python-ts-mode-hook #'indent-4)

(use-package eglot
  :ensure nil
  :hook (rust-ts-mode . eglot-ensure)
  :config
  ;; Tree-sitter already colors comments and strings, and Eglot's faces would
  ;; cover whitespace-mode's marks
  (setq eglot-semantic-token-types
        (seq-difference eglot-semantic-token-types '("comment" "string"))
  )
)

(use-package envrc
  :hook (after-init . envrc-global-mode)
)

