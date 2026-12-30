;;; near-vterm-tweaks.el --- vterm evil binding QoL -*- lexical-binding: t; -*-
;;
;; Copyright (C) 2026 near
;;
;; Author: near <jwarne90@gmail.com>
;; Maintainer: near <jwarne90@gmail.com>
;; Created: December 29, 2026
;; Modified: December 29, 2026
;; Version: 0.0.1
;; Keywords: convenience terminals text tools
;; Homepage: https://github.com/near/near-vterm-tweaks
;; Package-Requires: ((emacs "24.3"))
;;
;; This file is not part of GNU Emacs.
;;
;;; Commentary:
;;
;;  When using vterm within emacs with evil bindings, the "normal" mode
;;  functions fine so long as the underlying material isn't updated. If it is,
;;  it redraws the pane. This would not normally be an issue, since working in a
;;  document does not include constant screen updates. Interacting with tools in
;;  vterm does not guarantee this stability.
;;
;;  My workaround was to use the emacs binding: C-c C-t to set the minor mode
;;  manually to vterm-copy-mode. This disabled vterm--redraw, thus freezing the
;;  buffer state so incoming PTY output would not redraw or reset my cursor.
;;  Entering evil-normal-state triggers evil-collection-vterm-normal-mode-hook,
;;  which calls vterm-copy-mode.
;;
;;  I have not closely examined the hook, however if it:
;;  - does not hold copy mode open
;;  - does not lock copy mode
;;  then vterm will continue processing PTY output (vterm--filter), which calls
;;  vterm--redraw, our culprit, on every terminal refresh and resets the screen
;;  to the cursor location.
;;
;;  One thing I do like, however, is that if vterm-copy-mode is synced, hitting
;;  RET or y (copy) exits the copy mode. The previous workaround did not come
;;  with this convenience.
;;
;;; Code:

;; TODO Determine if setting vterm-copy-mode like this changes other normal
;; mode functions that I would like access to in vterm.

;; NOTE Curiously, creating this file and having and header spawn included some
;; information that is available but not provided and not quite correct.
;; TODO Learn where "Homepage" inherits from
;; TODO Learn where "Author" inherits from
;; TODO Learn where "Maintainer" inherits from
;; TODO Create github homepage
;; TODO Fix github homepage in header
;; TODO Fix author and maintainer values

(provide 'near-vterm-tweaks)

(after! vterm
  (defun near-vterm-tweaks-toggle-copy-mode ()
    "Toggle `vterm-copy-mode' and keep Evil state synchronized."
    (interactive)
    (if vterm-copy-mode
        (progn
          (vterm-copy-mode -1)
          (evil-insert-state))
      (vterm-copy-mode 1)
      (evil-normal-state)))

  ;; 1. Bind under Doom's localleader (`SPC m c`) for vterm-mode
  (map! :map vterm-mode-map
        :localleader
        :desc "Toggle copy mode" "c" #'near-vterm-tweaks-toggle-copy-mode)

  ;; 2. Bind `C-c C-t` across both Normal and Insert states in vterm
  ;; so manual toggling uses the same state-aware wrapper
  (map! :map vterm-mode-map
        :ni "C-c C-t" #'near-vterm-tweaks-toggle-copy-mode))

;;; near-vterm-tweaks.el ends here
