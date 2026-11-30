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

(after! vterm
  (setq vterm-shell "fish")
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

;(setq envrc-async t)

