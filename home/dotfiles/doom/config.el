;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

(setq doom-theme 'prismatic-pink
      doom-font "IosevkaLegible-12"
      display-line-numbers-type t
      which-key-idle-delay 0.5
      scroll-margin 4
      require-final-newline nil
      mode-require-final-newline nil
      evil-split-window-below t
      evil-vsplit-window-right t
)

;; To change indent for current file: M-x doom/set-indent-width, SPC t I for tabs/spaces
(setq-default indent-tabs-mode nil
              tab-width 2
              fill-column 100
)

(add-hook! 'prog-mode-hook #'rainbow-delimiters-mode)
(add-hook! '(prog-mode-hook text-mode-hook) #'display-fill-column-indicator-mode)

;; Disable title bar and border on niri (GTK3 decoration is too big)
(when (equal (getenv "XDG_CURRENT_DESKTOP") "niri")
  (add-to-list 'default-frame-alist '(undecorated . t))
)

;; Enable mouse in all terminals (zellij)
(add-hook 'tty-setup-hook #'xterm-mouse-mode)

;; Each window gets tabs for the buffers it has recently shown
(global-tab-line-mode +1)

(after! vterm
  (setq vterm-shell "fish")
  ;; Make insert mode behave like a regular terminal and pass through these keybinds
  ;; Add C-<escape> keybind to return to evil normal state
  (map! :map vterm-mode-map
        :i "C-c"        #'vterm--self-insert
        :i "C-x"        #'vterm--self-insert
        :i "C-h"        #'vterm--self-insert
        :i "C-g"        #'vterm--self-insert
        :i "<escape>"   #'vterm--self-insert
        :i "C-<escape>" #'evil-normal-state
  )
)

(after! transient
  (map! :map transient-map "<escape>" #'transient-quit-one)
)

;; Mouse clicks open entries in the same window, like RET.
(after! dired
  (map! :map dired-mode-map :n [mouse-2] #'dired-mouse-find-file)
)

(map! :leader
      :desc "Restart Emacs" "r" #'doom/restart
      :desc "File tree" "e" #'+treemacs/toggle
      ;; Abort instead of showing an error because the key is undefined.
      "b <escape>" #'keyboard-escape-quit
      "g <escape>" #'keyboard-escape-quit
)

(let ((insert-tab (cmds! (and (modulep! :editor snippets)
                              (yas-maybe-expand-abbrev-key-filter 'yas-expand))
                         #'yas-expand
                         #'tab-to-tab-stop)))
  ;; Terminals send TAB instead of <tab>, bind both.
  (map! :map prog-mode-map
        :n "<tab>" #'evil-shift-right-line
        :n "TAB" #'evil-shift-right-line
        :n "<backtab>" #'evil-shift-left-line
        :i "<tab>" insert-tab
        :i "TAB" insert-tab
        :i "<backtab>" #'evil-shift-left-line
        :v "<tab>" ">gv"
        :v "TAB" ">gv"
        :v "<backtab>" "<gv"
  )
)

(map! :map general-override-mode-map
      :nvm "C-h" #'evil-window-left
      :nvm "C-j" #'evil-window-down
      :nvm "C-k" #'evil-window-up
      :nvm "C-l" #'evil-window-right
)

;; Select all with Ctrl+A in normal/visual/insert modes
(defun my/select-all ()
  (interactive)
  (evil-visual-select (point-min) (point-max) 'line)
)
(map! :nvi "C-a" #'my/select-all)

;; Don't lowercase the selection by accident, use gu
(map! :v "u" #'ignore)

(after! whitespace
  (setq whitespace-style '(face spaces space-mark tabs tab-mark trailing newline newline-mark)
        whitespace-display-mappings
        '((space-mark ?\s [?·] [?.])
          (space-mark ?\u00A0 [?¤] [?_])
          (tab-mark ?\t [?› ?\t] [?> ?\t])
          (newline-mark ?\n [?¬ ?\n] [?$ ?\n])
        )
  )
)
(setq whitespace-global-modes '(prog-mode conf-mode markdown-mode org-mode))
;; Turn on whitespace mode before the first file's major mode, otherwise Doom's
;; indentation hook makes the buffer use a local `whitespace-style'.
(global-whitespace-mode +1)

;; Make org files look like regular text files
(after! org
  (setq org-startup-indented nil
        org-hide-leading-stars nil
        org-link-descriptive nil
  )
)

;; `o'/`O' on a list item start a sibling item
(setq evil-org-special-o/O '(table-row item))

;; Tree-sitter already colors comments and strings, and Eglot's faces would
;; cover whitespace-mode's marks
(after! eglot
  (setq eglot-semantic-token-types
        (seq-difference eglot-semantic-token-types '("comment" "string"))
  )
)

;(setq envrc-async t)

