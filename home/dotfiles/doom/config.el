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

(setq-default indent-tabs-mode nil
              tab-width 2
)

(add-hook! 'prog-mode-hook #'rainbow-delimiters-mode)

(xterm-mouse-mode -1) ;; keep terminal's mouse selection in TUI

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

(map! :map prog-mode-map
      :n "<tab>" #'evil-shift-right-line
      :n "<backtab>" #'evil-shift-left-line
      :i "<tab>" (cmds! (and (modulep! :editor snippets)
                             (yas-maybe-expand-abbrev-key-filter 'yas-expand))
                        #'yas-expand
                        #'tab-to-tab-stop)
      :i "<backtab>" #'evil-shift-left-line
      :v "<tab>" ">gv"
      :v "<backtab>" "<gv"
)

(map! :map general-override-mode-map
      :nvm "C-h" #'evil-window-left
      :nvm "C-j" #'evil-window-down
      :nvm "C-k" #'evil-window-up
      :nvm "C-l" #'evil-window-right
)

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

;(setq envrc-async t)

