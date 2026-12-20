;;; init.el -*- lexical-binding: t; -*-

(require 'meow)

(defun my/append-at-line-end ()
  "行末へ移動して挿入状態に入る。"
  (interactive)
  (move-end-of-line 1)
  (meow-insert))

(meow-normal-define-key
  ;; 移動
  '("h" . meow-left)
  '("j" . meow-next)
  '("k" . meow-prev)
  '("l" . meow-right)
  '("w" . meow-next-word)
  '("b" . meow-back-word)
  '("g g" . beginning-of-buffer)
  '("g e" . end-of-buffer)
  '("g h" . move-beginning-of-line)
  '("g l" . move-end-of-line)
  '("f" . meow-find)
  '("t" . meow-till)
  '("/" . meow-visit)
  '("n" . meow-search)
  ;; 挿入へ
  '("i" . meow-insert)
  '("a" . meow-append)
  '("A" . my/append-at-line-end)
  '("o" . meow-open-below)
  '("O" . meow-open-above)
  ;; 編集
  '("d" . meow-kill)
  '("c" . meow-change)
  '("y" . meow-save)
  '("p" . meow-yank)
  '("u" . meow-undo)
  '("U" . undo-redo)
  '("x" . meow-line)
  '(";" . meow-cancel)
  ;; コマンド受付
  '("SPC" . meow-keypad)
  ;; 回数
  '("0" . meow-digit-argument)
  '("1" . meow-digit-argument)
  '("2" . meow-digit-argument)
  '("3" . meow-digit-argument)
  '("4" . meow-digit-argument)
  '("5" . meow-digit-argument)
  '("6" . meow-digit-argument)
  '("7" . meow-digit-argument)
  '("8" . meow-digit-argument)
  '("9" . meow-digit-argument))

;; 挿入から通常へ
(define-key meow-insert-state-keymap (kbd "C-[") #'meow-insert-exit)

(meow-global-mode 1)

;; DDSKK
(setq skk-large-jisyo (getenv "SKK_LARGE_JISYO"))
(global-set-key (kbd "C-x C-j") #'skk-mode)

;; DDSKK の「かな」の時に Normal へ遷移できるようにする。
(with-eval-after-load 'skk
  (define-key skk-j-mode-map (kbd "<escape>") #'meow-insert-exit)
  (define-key skk-j-mode-map (kbd "C-[") #'meow-insert-exit))

;; 挿入モードに入ったら DDSKK を半角で有効。
(add-hook 'meow-insert-enter-hook
	  (lambda ()
	    (unless (bound-and-true-p skk-mode)
	      (skk-mode 1))
	    (skk-latin-mode 1)))

;; 抜けたら半角へ戻す。
(add-hook 'meow-insert-exit-hook
	  (lambda ()
	    (when (bound-and-true-p skk-mode)
	      (skk-mode 0 ))))
