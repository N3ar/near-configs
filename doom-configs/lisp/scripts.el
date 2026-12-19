(load! "logseq-indent")
(load! "rss-feeds")

(when (file-exists-p
       (expand-file-name "lisp/llvm-ir-ls.el" doom-user-dir))
  (load! "llvm-ir-ls"))
