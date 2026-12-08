;; -*- lexical-binding: t; -*-
(require 'init-core)

;; (defun apply-fonts ()
;;   "Apply the configured fonts to the default and variable-pitch faces."
;;   (set-face-attribute 'default nil
;;                       :family "monospace"
;;                       :height font-height
;;                       :weight 'semi-light)
;;   (set-face-attribute 'variable-pitch nil
;;                       :family "sans"
;;                       :height font-height))

(setq visual-line-mode t)
(dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
  (add-hook hook #'visual-line-mode))

(setq display-line-numbers-type t)
(dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
 (add-hook hook #'display-line-numbers-mode))


(global-set-key (kbd "C-=") #'text-scale-increase)
(global-set-key (kbd "C--") #'text-scale-decrease)


(provide 'init-ui)
