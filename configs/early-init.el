;;; early-init.el -*- lexical-binding: t; -*-

;; 自動生成ファイルを無効にする。
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq auto-save-list-file-prefix nil)
(setq create-lockfiles nil)

;; IME を起動しない。
(setq pgtk-use-im-context-on-new-connection nil)
