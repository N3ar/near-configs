(load! "logseq-indent")
(load! "rss-feeds")

(when (file-exists-p
       (expand-file-name "lisp/llvm-ir-ls.el" doom-user-dir))
  (load! "llvm-ir-ls"))

;; TODO Is there a way to create a formatted list and loop/load if exists?
(when (file-exists-p
       (expand-file-name "lisp/near-vterm-tweaks.el" doom-user-dir))
  (load! "near-vterm-tweaks"))
