;; -*- lexical-binding: t; -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(setq package-selected-packages '(exec-path-from-shell solarized-theme magit))

(when (memq window-system '(mac ns x pgtk))
  (exec-path-from-shell-initialize))

(global-display-line-numbers-mode 1)
(show-paren-mode 1)
;(line-number-mode 1)
;(column-number-mode 1)
;(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(set-default 'truncate-lines t)
(set-frame-font "Inconsolata-14" nil t)
(load-theme 'solarized-light t)
(setq magit-diff-refine-hunk 'all)
;(global-set-key (kbd "C-c a") 'org-agenda)

(setq backup-directory-alist '(("." . "~/.emacs.d/backups/"))
      auto-save-file-name-transforms '((".*" "~/.emacs.d/auto-save/" t))
      create-lockfiles nil)
(make-directory "~/.emacs.d/backups/" t)
(make-directory "~/.emacs.d/auto-save/" t)

(setq custom-file "~/.emacs.d/custom.el")
(load custom-file t t)
