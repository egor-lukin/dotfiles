;; -*- lexical-binding: t; -*-

(require 'init-core)

(use-package evil
  :init
  (setq evil-want-keybinding nil
        evil-want-integration t
        evil-want-C-u-scroll t
        evil-undo-system 'undo-redo
        evil-split-window-below t
        evil-vsplit-window-right t)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :init
  (setq evil-collection-binding-overrides
	'((repl-submit  :state insert)
	  (repl-newline :state normal)))
  :config
  (evil-collection-init))


(with-eval-after-load 'evil
  (evil-define-operator el-comment-or-uncomment (beg end)
    "Toggle comments between BEG and END."
    :move-point nil
    (comment-or-uncomment-region beg end))

  (evil-define-key '(normal visual) 'global
    "gc" #'el-comment-or-uncomment))


(use-package evil-surround
  :after evil
  :config
  (global-evil-surround-mode 1))

(use-package evil-org
  :after (evil org)
  :hook (org-mode . evil-org-mode)
  :config
  (require 'evil-org-agenda)
  (evil-org-agenda-set-keys))


(use-package general
  :demand t
  :config
  (general-create-definer el-leader!
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :non-normal-prefix "M-SPC"
    :prefix-command 'el-leader-prefix-command
    :prefix-map 'el-leader-map))

(which-key-mode 1)
(setq which-key-idle-delay 0.3)

(el-leader!
  "SPC" '(project-find-file :which-key "find file in project")
  ":"   '(execute-extended-command :which-key "M-x")
  "/"   '(consult-ripgrep :which-key "search project")
  ","   '(consult-buffer :which-key "switch buffer")
  "u"   '(universal-argument :which-key "universal arg")
  "."   '(dired-jump :which-key "dired jump")

  "w"   '(:keymap evil-window-map :which-key "window")
  )

(global-set-key (kbd "C-c w u") #'winner-undo)
(global-set-key (kbd "C-c w p") #'winner-redo)

(setq x-super-keysym 'meta)

(provide 'init-keys)
