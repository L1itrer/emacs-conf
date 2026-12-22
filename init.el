;;; Basics
(tool-bar-mode -1) ; nuke the tool bar
(menu-bar-mode -1) ; nuke the menu bar
(setq inhibit-startup-screen 1)
;(scroll-bar-mode -1) ; nuke the scroll bar


(setq visible-bell nil
      ring-bell-funtion #'ignore) ; disable annoying sound on windows
(set-fringe-mode 10) ; some space for scrolling

;;; Ido mode (hints in minibuffer)
(ido-mode 1)
(ido-everywhere 1)

; Set font (assume Jet Brans Mono is installed)
(set-frame-font "JetBrainsMono 20")

; Make esc act as <C-g>
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
(global-set-key (kbd "C-x c") 'compile)

; Set some dark theme
(load-theme 'wombat)

;;; Line and column numbers
;(setq display-line-numbers 'relative)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

; always open vertically when emacs has a choice
;(setq
;   split-width-threshold 0
;   split-height-threshold nil)

; human readable file sizes in Dired
(setq dired-listing-switches "-alh")

; Ansi escape codes in Compilation mode
(require 'ansi-color)
(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)

; treesitter stuff
(require 'treesit)
(add-to-list 'treesit-language-source-alist
	     '(jai "https://github.com/cpoile/tree-sitter-jai"))


(load-file "~/.emacs.d/vendor/jai-mode.el")
(require 'jai-mode)

(load-file "~/.emacs.d/vendor/simpc-mode.el")
(require 'simpc-mode)
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

; (load-file "~/.emacs.d/vendor/jai-ts-mode.el")
; (require 'jai-ts-mode)

; (use-package jai-ts-mode
;   :ensure (:host github :repo "cpoile/jai-ts-mode")
;   :mode "\\.jai\\'")
