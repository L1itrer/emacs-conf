;;; Basics
(tool-bar-mode -1) ; nuke the tool bar
(menu-bar-mode -1) ; nuke the menu bar
(setq inhibit-startup-screen 1)
;(scroll-bar-mode -1) ; nuke the scroll bar


(setq visible-bell t) ; disable annoying sound on windows
(set-fringe-mode 10) ; some space for scrolling

;;; Ido mode (hints in minibuffer)
(ido-mode 1)
(ido-everywhere 1)

; Set font (assume Jet Brans Mono is installed)
(set-frame-font "JetBrainsMono 20")

; Make esc act as <C-g>
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

; Set some dark theme
(load-theme 'wombat)

;;; Line and column numbers
;(setq display-line-numbers 'relative)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

; human readable file sizes in Dired
(setq dired-listing-switches "-alh")

; Ansi escape codes in Compilation mode
(require 'ansi-color)
(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)


