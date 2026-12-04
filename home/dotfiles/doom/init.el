;;; $DOOMDIR/init.el -*- lexical-binding: t; -*-

;; Run 'doom sync' after changing this file.

(doom! :completion
       (corfu +orderless)
       vertico

       :ui
       doom
       dashboard
       hl-todo
       modeline
       ophints
       (popup +defaults)
       treemacs
       (vc-gutter +pretty)
       vi-tilde-fringe
       workspaces

       :editor
       (evil +everywhere)
       file-templates
       fold
       snippets
       (whitespace +guess)

       :emacs
       dired
       electric
       tramp
       undo
       vc

       :term
       vterm

       :checkers
       (syntax +flymake)

       :tools
       direnv
       (eval +overlay)
       lookup
       (lsp +eglot)
       magit
       tree-sitter

       :os
       tty

       :lang
       (cc +lsp +tree-sitter)
       data
       emacs-lisp
       (go +lsp +tree-sitter)
       (haskell +lsp +tree-sitter)
       (java +lsp +tree-sitter)
       (javascript +lsp +tree-sitter)
       (json +lsp +tree-sitter)
       (kotlin +lsp +tree-sitter)
       (lua +lsp +tree-sitter)
       markdown
       (nix +lsp +tree-sitter)
       org
       (python +lsp +tree-sitter)
       (rust +lsp +tree-sitter)
       (sh +fish +lsp +tree-sitter)
       (yaml +lsp +tree-sitter)

       :config
       (default +bindings +smartparens)
)
