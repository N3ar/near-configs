;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;;; Commentary:
;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!

;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
;;(setq doom-theme 'doom-one)

;;; Code
;;; TODO Remove GPTEL, prefer hermes anyways
;;;     It is likely unmaintained
;;; TODO Figure out if it is better to have functions defined together or where
;;;     they are used
;; Helpers
(defun near/unsetenv (var)
  "Remove VAR from Emacs process environment."
  (setenv var nil))

;; Handle TTY Usage
;; TODO Make TTY use ascii configs
;; TODO Make TTY use robby russel instead of powerline10k
;; TODO Make emacs use currectly spaced symbol set
(defun near/linux-vt-console-p ()
  "True when running on the Linux virtual console (e.g. tty1, TERM=linux)."
  (and (not (display-graphic-p))
       (let ((term (getenv "TERM")))
         (or (equal term "linux")
             ;; Sometimes you'll see these on weird console setups:
             (equal term "vt100")
             (equal term "vt220")))))

(when (near/linux-vt-console-p)
  ;; --------- Modeline / icons ------------
  (setq doom-modeline-icon nil
        doom-modeline-major-mode-icon nil
        doom-modeline-minor-modes nil
        doom-modeline-buffer-file-name-style 'file-name
        doom-modeline-enable-word-count nil)

  ;; --------- Pretty / Unicode-ish features -----------
  ;; Doom's "pretty" features rely on symbols & glyphs that a VT console lacks
  (setq doom-symbol-fallback-font-families nil)

  ;; Turn off symbol prettification that producesp glyhs
  (when (boundp 'prettify-symbols-mode)
    (add-hook 'after-change-major-mode-hook
              (lambda () (prettify-symbols-mode -1))))

  ;; Turn off ligatures if used
  (when (fboundp 'ligature-mode)
    (add-hook 'after-change-major-mode-hook
              (lambda () (ligature-mode -1))))

  ;; --------- Org-specific tofu offenders -----------
  ;; I don't use org-superstar, leaving empty

  ;; --------- General sanity ----------
  ;; Less visual noise on raw console
  (setq display-line-numbers-type nil))

;; Configure spacemacs dark
(setq doom-theme 'spacemacs-dark)
                                        ;frame-background-mode 'dark)

;; Darken spacemacs buffer Spacemacs background theme to match number column
(defun near/spacemacs-better-bg ()
  "Set the buffer background to match backgroun above."
  ;; TODO Fix this so it works in my regular case as well as in terminal
  ;; TODO Probe for 256bit color availability & adjust
  ;; NOTE IF I want to use #171421 I will get the deep blue from gnome term
  (let ((bg (if (display-graphic-p) "#212026" "black")))
    (setq frame-background-mode 'dark)
    (set-face-background 'default bg)
    (set-face-background 'fringe bg)
    ;;(when (facep 'line-number)
    ;;(set-face-background 'line-number bg))
    ;;(when (facep 'line-number-current-line)
    ;;(set-face-background 'line-number-current-line bg))
    (when (facep 'font-lock-comment-face)
      (set-face-background 'font-lock-comment-face bg))))

(add-hook 'doom-load-theme-hook #'near/spacemacs-better-bg)

;; rm fringe
;;(fringe-mode 0)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

;;;; Inline completion in Elisp eval prompt with company
;;(add-hook 'eval-expression-minibuffer-setup-hook
;;(lambda ()
;;(setq-local completion-preview-overlay-priority 1200)
;;(completion-preview-mode 1)))

;;; Commentary:
;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;;; Code:
;; Set vterm font
(setq doom-unicode-font doom-font)
;; NOTE Removed by preference
;;(defvar my/vterm-font-family "MesloLGS NF"
;;"Font family to use in vterm buffers.")

(after! vterm
  ;;(add-hook 'vterm-mode-hook
  ;;(lambda ()
  ;;(setq-local buffer-face-mode-face `(:family my/vterm-font-family))
  ;;(buffer-face-mode 1)))
  (setq vterm-module-cmake-args "-DUSE_SYSTEM_LIBVTERM=yes"))

;; org-logseq enable in logseq dir
(defun near/enable-org-logseq ()
  "Enable `org-logseq-mode' if the current file is inside `org-logseq-dir'."
  (when (and buffer-file-name
             (file-in-directory-p buffer-file-name org-logseq-dir))
    (org-logseq-mode 1)))

;; Configure org-logseq
(use-package! org-logseq
  :custom
  (org-logseq-dir "~/Documents/notes")
  :hook
  (org-mode . near/enable-org-logseq))

;; Configure embr
(use-package! embr
  :defer t
  :init
  (setq embr-dispatch-key "C-c")
  :config
  ;; Set to 'canvas if you have Emacs canvas patch, otherwise it defaults to image streaming
  ;; (setq embr-render-backend 'canvas)
  (setq embr-hover-rate 25)          ; Lower hover rate to reduce CDP load
  (setq embr-jpeg-quality 75))       ; Drop qual 80>75 for faster frame encoding

;; Browser dispatch
;; Browser dispatch
(defun near/browse-url (url &optional new-window)
  "Ask whether to open URL in Emacs or the system browser.

In graphical Emacs, prefer embr and fall back to EWW
if embr raises an error.
In terminal Emacs, use EWW.
Otherwise, open with the system default browser."
  (if (y-or-n-p "Open in Emacs? ")
      (if (display-graphic-p)
          (condition-case err
              (progn
                (require 'embr)
                (embr-browse url new-window))
            (error
             (message "embr failed: %s; falling back to EWW"
                      (error-message-string err))
             (eww-browse-url url new-window)))
        (eww-browse-url url new-window))
    (browse-url-xdg-open url new-window)))

;; Browser routing
(after! browse-url
  (setq browse-url-browser-function #'near/browse-url
        browse-url-secondary-browser-function
        #'browse-url-xdg-open))

;; Configure eaf - Emacs Application Framework - for stable browser alt to embr
;;(use-package! :eaf
;;:config
;;(require 'eaf-browser)
;;(setq browse-url-browser-function 'eaf-open-browser)
;;(setq eaf-browser-enable-adblocker "true")
;;(setq eaf-browser-continue-where-left-off t))

;; END Browser Configuration

;; Configure mu4e / email
(after! mu4e
  ;; Hard-wrap outgoing emails at column 80.
  (setq message-fill-column 80)

  ;; Shared mail configuration
  (setq mu4e-get-mail-command "mbsync --all"
        mu4e-update-interval 300
        mu4e-context-policy 'pick-first
        mu4e-compose-context-policy 'ask-if-none
        mu4e-sent-messages-behavior 'delete
        mu4e-compose-format-flowed nil
        mu4e-index-cleanup nil
        mu4e-index-lazy-check t
        sendmail-program (executable-find "msmtp")
        send-mail-function #'sendmail-send-it
        message-send-mail-function #'message-send-mail-with-sendmail
        message-sendmail-f-is-evil t
        message-sendmail-extra-arguments '("--read-envelope-from")
        )

  ;; Retrieve SMTP passwords from pass
  (require 'auth-source-pass)
  (auth-source-pass-enable)

  ;; Tell Doom all three are Gmail accounts
  (setq +mu4e-gmail-accounts
        '(("jwarne90@gmail.com" . "/jwarne90")
          ("jwarne@phidyn.com" . "/phidyn")
          ("jwarne@malachite.llc" . "/malachite")))

  ;; Account 1: jwarne90@gmail.com
  (set-email-account! "jwarne90"
                      '((user-mail-address . "jwarne90@gmail.com")
                        (mu4e-sent-folder . "/jwarne90/[Gmail]/Sent Mail")
                        (mu4e-drafts-folder . "/jwarne90/[Gmail]/Drafts")
                        (mu4e-trash-folder . "/jwarne90/[Gmail]/Trash")))

  ;; Account 2: Phi Dynammics
  (set-email-account! "phidyn"
                      '((user-mail-address . "jwarne@phidyn.com")
                        (mu4e-sent-folder . "/phidyn/[Gmail]/Sent Mail")
                        (mu4e-drafts-folder . "/phidyn/[Gmail]/Drafts")
                        (mu4e-trash-folder . "/phidyn/[Gmail]/Trash"))
                      t)

  ;; Account 3: Malachite LLC
  (set-email-account! "malachite"
                      '((user-mail-address . "jwarne@malachite.llc")
                        (mu4e-sent-folder . "/malachite/[Gmail]/Sent Mail")
                        (mu4e-drafts-folder . "/malachite/[Gmail]/Drafts")
                        (mu4e-trash-folder . "/malachite/[Gmail]/Trash")))

  (add-hook 'mu4e-compose-mode-hook
            (lambda ()
              (setq-local fill-column 80)
              (auto-fill-mode 1))))

;; Configure emacs-opencode - Lazy load the packages upon use
(use-package! emacs-opencode
  :commands (opencode
             opencode-ask
             opencode-ask-contextual
             opencode-open-session
             opencode-sessions
             opencode-sessions-sidebar
             opencode-send-to-session
             opencode-send-context-to-session
             opencode-sessions-indicator-mode)
  :init
  (map! :leader
        (:prefix "o l"
                 (:prefix "o"
                  :desc "opencode (new session)"            "RET" #'opencode
                  :desc "opencode ask with context"         "a"   #'opencode-ask-contextual
                  :desc "opencode ask"                      "A"   #'opencode-ask
                  :desc "opencode open session"             "r"   #'opencode-open-session
                  :desc "opencode sessions"                 "s"   #'opencode-sessions
                  :desc "opencode sessions sidebar"         "b"   #'opencode-sessions-sidebar
                  :desc "opencode send to session"          "S"   #'opencode-send-to-session
                  :desc "opencode send context to session"  "X"   #'opencode-send-context-to-session
                  :desc "opencode mode-line indicator"      "i"   #'opencode-sessions-indicator-mode)))
  (after! which-key
    (which-key-add-key-based-replacements
      (general--concat t doom-leader-key "o l o") "opencode"
      (general--concat t doom-leader-alt-key "o l o") "opencode")))

;; GPTEL Install
;; TODO Put in Keyring
;; NOTE: Do NOT store API keys in plaintext in config.el. Prefer env vars or auth-source.
;; - OPENAI_API_KEY: used for the OpenAI backend
;; - ANTHROPIC_API_KEY: optional if you also configure an Anthropic backend in gptel
;;:init
;;;; Helper to fetch secrets from env or auth-source (Doom already enables auth-source).
;;(defun my/auth-source-secret (host &optional user)
;;"Return a secret for HOST (and optional USER) from auth-source, or nil."
;;(require 'auth-source)
;;(let* ((found (car (auth-source-search :host host
;;:user user
;;:max 1
;;:require '(:secret))))
;;(secret (plist-get found :secret)))
;;(when secret
;;(if (functionp secret) (funcall secret) secret))))
(use-package! gptel
  :commands (gptel gptel-menu)

  :preface
  ;; Local Ollama backend (chat models only)
  (defvar my/gptel-ollama-backend
    (gptel-make-ollama "Ollama"
      :host "localhost:11434"
      :stream t
      :models
      ;; This set of models tuned for Razer Laptop with 8gb VRAM 5070
      '((qwen3.5:9b
         :description "Qwen 3.5 9b (local reasoning)"
         :capabilities (reasoning json tool-use)
         :context-window 8
         :request-params (:options (:num_ctx 8192)))
        (qwen3:8b
         :description "Qwen 3 8b (local worker)"
         :capabilities (json tool-use)
         :context-window 16
         :request-params (:options (:num_ctx 16384)))
        (qwen2.5-coder:7b-instruct
         :description "Qwen 2.5 7B (local coder)"
         :capabilities (json)
         :context-window 16
         :request-params (:options (:num_ctx 16384)))))
    "gptel backend for local Ollama models.")

  ;; --- Convenience commands for fast switching (buffer-local) ---
  (defun near/gptel-use-ollama (&optional model)
    "Switch current buffer to Ollama backend, optionally selecting MODEL."
    (interactive)
    (setq-local gptel-backend my/gptel-ollama-backend)
    (when model (setq-local gptel-model model))
    (message "gptel: using Ollama%s"
             (if model (format " (%s)" model) "")))

  ;;(setq! gptel-api-params
  ;;`(("reasoning_effort" . "minimal")   ;; or "low", "medium", "high"
  ;;("max_completion_tokens" . 1500)
  ;;)))

  (defun near/gptel-ollama-worker () (interactive) (near/gptel-use-ollama 'qwen3:8b))
  (defun near/gptel-ollama-coder  () (interactive) (near/gptel-use-ollama 'qwen2.5-coder:7b-instruct))
  (defun near/gptel-ollama-planner() (interactive) (near/gptel-use-ollama 'qwen3.5:9b))

  ;; Keybindings need to be available before loading
  ;; NOTE Currently Disabled
  ;;:init
  ;;(map! :leader
  ;;(:prefix "o l"
  ;;:desc "gptel" "RET" #'gptel
  ;;:desc "gptel menu" "m" #'gptel-menu
  ;;:desc "gptel Ollama worker (qwen3:8b)" "w" #'near/gptel-ollama-worker
  ;;:desc "gptel Ollama coder (qwen2.5-coder:7b)" "c" #'near/gptel-ollama-coder
  ;;:desc "gptel Ollama planner (qwen3.5:9b)" "p" #'near/gptel-ollama-planner
  ;;:desc "gptel OpenAI thinker (gpt-5.2)" "x" #'near/gptel-openai-think
  ;;:desc "gptel OpenAI worker (gpt-5-mini)" "g" #'near/gptel-openai-mini))

  ;; Label the prefix in which-key instead of using (:prefix (".." . "LLM")).
  (after! which-key
    (which-key-add-key-based-replacements
      (general--concat t doom-leader-key "o l") "LLM"
      (general--concat t doom-leader-alt-key "o l") "LLM"))

  :config
  (setq! gptel-api-key "replaceme")

  ;; Set default model
  (setq! gptel-backend my/gptel-ollama-backend)
  (setq! gptel-model 'qwen3.5:9b)

  ;; Set model parameters
  (setq! gptel-temperature 0.7)      ; Range: 0.0 to 2.0 (lower = more focused, higher = more creative)
  (setq! gptel-max-tokens nil)       ; Maximum tokens in response (nil = no limit)

  ;; Optional: Set other parameters
  ;; (setq! gptel-top-p 1.0)          ; Nucleus sampling (0.0 to 1.0)
  ;; (setq! gptel-frequency-penalty 0.0)  ; Reduce repetition (-2.0 to 2.0)
  ;; (setq! gptel-presence-penalty 0.0)   ; Encourage new topics (-2.0 to 2.0)
  )

(after! gptel
  ;; Built-in backend (already registered by gptel)
  (defvar near/gptel-openai-backend (gptel-get-backend "ChatGPT"))

  (defun near/gptel-use-openai (&optional model)
    (interactive)
    (setq-local gptel-backend near/gptel-openai-backend)
    (when model (setq-local gptel-model model)))

  (defun near/gptel-openai-mini  () (interactive) (near/gptel-use-openai 'gpt-5-mini))
  (defun near/gptel-openai-think () (interactive) (near/gptel-use-openai 'gpt-5.2)))

;; Claudemacs Install
(use-package! claudemacs
  :commands (claudemacs-transient-menu)
  :config
  (require 'claudemacs)

  ;; TODO Replace localhost:11434 when I have a model that supports tool calling
  (defun near/claude-profile-ollama ()
    "Configure env for Claude Code -> local Ollama."
    (interactive)
    ;; Ollama's Claude Code integration uses these 3 vars
    (setenv "ANTHROPIC_BASE_URL" "http://192.168.20.96:11434")
    (setenv "ANTHROPIC_AUTH_TOKEN" "ollama")
    ;;(setenv "ANTHROPIC_API_KEY" "")
    (message "Claude Code: using LOCAL Ollama (http://localhost:11434)"))

  (defun near/claude-profile-anthropic ()
    "Configure env for Claude Code -> hosted Antropic without disrupting existing auth."
    (interactive)
    ;; Remove local-ollama overrides
    (near/unsetenv "ANTHROPIC_BASE_URL")
    (near/unsetenv "ANTHROPIC_AUTH_TOKEN")
    ;;(near/unsetenv "ANTHROPIC_API_KEY")
    (message "Claude Code: using HOSTED Anthropic (default auth)"))

  ;; NOTE This is deactivated until I get a model that supports toolcalling setup elsewhere
  (defun near/claudemacs-start-qwen3.5 ()
    "Start Claudemacs using local Ollama."
    (interactive)
    (near/claude-profile-ollama)
    (setenv "ANTHROPIC_MODEL" "qwen3.5:9b-8k")
    (call-interactively #'claudemacs-transient-menu))

  (defun near/claudemacs-start-anthropic ()
    "Start Claudemacs using hosted Anthropic."
    (interactive)
    (near/claude-profile-anthropic)
    (call-interactively #'claudemacs-transient-menu))

  (define-key prog-mode-map (kbd "C-c C-e") #'claudemacs-transient-menu)
  (define-key emacs-lisp-mode-map (kbd "C-c C-e") #'claudemacs-transient-menu)
  (define-key text-mode-map (kbd "C-c C-e") #'claudemacs-transient-menu)

  (map! :leader
        (:prefix ("o l" . "LLM")
         :desc "Claudemacs (local qwen3.5)" "e" #'near/claudemacs-start-qwen3.5
         :desc "Claudemacs (hosted Anthropic)" "E" #'near/claudemacs-start-anthropic)))

;; TODO Update with python when I actually use it

;; Set EAT scrollback size (doc suggestion)
(with-eval-after-load 'eat
  (setq eat-term-scrollback-size 400000))

;; Window placement
(add-to-list 'display-buffer-alist
             '("^\\*claudemacs"
               (display-buffer-in-side-window)
               (side . right)
               (window-width . 0.33)))

;; Prevent Claude from just saving files
(global-auto-revert-mode 1)

;; Linux notification behavior + sound
(setq claudemacs-notification-auto-dismiss-linux nil)
(setq claudemacs-notification-sound-linux "message-new-instant")

;; Agent shell configs
(use-package! agent-shell
  :commands (agent-shell
             agent-shell-qwen-start
             agent-shell-hermes-start-agent
             agent-shell-openai-start-codex)
  :config
  (require 'acp)
  (require 'agent-shell)
  (require 'agent-shell-qwen)
  (require 'agent-shell-hermes)
  (require 'agent-shell-openai)

  ;; No default, M-x agent-shell prompts selection
  (setq agent-shell-preferred-agent-config nil)

  ;; Show only agents I actually want to choose from
  (setq agent-shell-agent-configs
        (list
         (agent-shell-qwen-make-agent-config)
         (agent-shell-hermes-make-agent-config)
         (agent-shell-openai-make-codex-config)))

  ;; Qwen Code auth is handled by ~/.qwen/settings.json / ~/.qwen/.env.
  ;; Do not let agent-shell try Qwen OAuth.
  (setq agent-shell-qwen-authentication
        (agent-shell-qwen-make-authentication :none t))

  ;; Make the environment explicit for the spawned qwen ACP process.
  ;; Change ~/.qwen/.env if your env file lives elsewhere.
  (setq agent-shell-qwen-environment
        (agent-shell-make-environment-variables
         :inherit-env t
         :load-env "~/.qwen/.env"
         "OLLAMA_KEY" (or (getenv "OLLAMA_KEY") "ollama")))

  ;; Hermes ACP
  (setq agent-shell-hermes-acp-command '("hermes" "acp"))

  ;; Hermes edit behavior
  ;; nil = ask every time
  ;; accept_edits = auto-approve workspace + /tmp
  ;; dont_ask = auto-approve all
  (setq agent-shell-hermes-default-session-mode-id "accept-edits")

  ;; Explicit env for hermes ACP
  (setq agent-shell-hermes-environment
        (agent-shell-make-environment-variables
         :inherit-env t
         :load-env "~/.hermes/.env"))

  ;; Codex ACP
  ;; Using ChatGPT login (subscription support) and using local envrionment
  ;; Set ACP mode to "agent" between: read-only | agent | agent-full-access
  (setq agent-shell-openai-codex-acp-command '("codex-acp"))
  (setq agent-shell-openai-authentication
        (agent-shell-openai-make-authentication :login t))
  (setq agent-shell-openai-codex-environment
        (agent-shell-make-environment-variables
         :inherit-env t))
  (setq agent-shell-openai-default-session-mode-id "agent"))

;; Font Fallback on linux
(defun near/setup-custom-font-fallbacks-linux ()
  (interactive)
  "Configure font fallbacks on linux for symbols and emojis.
This will need to be called every time you change your font size,
to load the new symbol and emoji fonts."

  (setq use-default-font-for-symbols nil)

  ;; --- Configure for 'symbol' script ---
  ;; We add fonts one by one. Since we use 'prepend',
  ;; the last one added here will be the first one Emacs tries.
  ;; So, list them in reverse order of your preference.

  ;; Least preferred among this list for symbols (will be at the end of our preferred list)
  ;; (set-fontset-font t 'symbol "FreeSerif" nil 'prepend)
  ;; (set-fontset-font t 'symbol "NotoSansSymbols2" nil 'prepend)
  ;; (set-fontset-font t 'symbol "NotoSansCJKJP" nil 'prepend)
  ;; (set-fontset-font t 'symbol "unifont" nil 'prepend)
  (set-fontset-font t 'symbol "DejaVu Sans Mono" nil 'prepend)
  ;; Most preferred for symbols -- use your main font here
  (set-fontset-font t 'symbol "JetBrainsMono Nerd Font Mono" nil 'prepend)
  (set-fontset-font t 'symbol "Symbols Nerd Font Mono" nil 'prepend)


  ;; --- Configure for 'emoji' script ---
  ;; Add fonts one by one, in reverse order of preference.

  ;; Least preferred among this list for emojis
  ;; (set-fontset-font t 'emoji "FreeSerif" nil 'prepend)
  ;; (set-fontset-font t 'emoji "NotoSansSymbols2" nil 'prepend)
  ;; (set-fontset-font t 'emoji "NotoSansCJKJP" nil 'prepend)
  ;; (set-fontset-font t 'emoji "unifont" nil 'prepend)
  (set-fontset-font t 'emoji "DejaVuSans" nil 'prepend)
  ;; (set-fontset-font t 'emoji "Noto Emoji" nil 'prepend) ;; If you install Noto Emoji
  ;; Most preferred for emojis -- use your main font here
  (set-fontset-font t 'emoji "JetBrainsMono Nerd Font Mono" nil 'prepend)
  (set-fontset-font t 'emoji "Symbols Nerd Font Mono" nil 'prepend)
  )

;; to test if you have a font family installed:
;;   (find-font (font-spec :family "DejaVu Sans Mono"))

;;;; Setup Rust LSP Server
;; Fix project root first
;;(after! rustic
;;  (setq rustic-lsp-server 'rust-analyzer))

;;;; Setup LLDB
(after! dape
  ;; Override the built-in adapter to use your absolute path
  (setf (alist-get 'lldb-dap dape-configs)
        '(modes (c-mode c-ts-mode c++-mode c++-ts-mode rust-mode rust-ts-mode rustic-mode)
          ensure dape-ensure-command
          command "/opt/llvm/19.1.2/bin/lldb-dap"
          command-cwd dape-command-cwd
          :type "lldb-dap"
          :request "launch"
          :cwd "."
          :program "a.out"))

  ;; Optional: make the minibuffer start on LLDB
  ;; (setq dape-command '(lldb-dap))
  )

;; Then, add the fonts after your setup is complete:
(add-hook 'emacs-startup-hook
          (lambda ()
            (progn
              (when (string-equal system-type "gnu/linux")
                (near/setup-custom-font-fallbacks-linux)))))

;; Enable ActivityWatch
(after! activity-watch-mode
  (setq activity-watch-api-host "http://localhost:5600")
  (global-activity-watch-mode 1))

;; Enable llvm-mode
(use-package! llvm-mode
  :mode ("\\.ll\\'" . llvm-mode))

;; Configure EGLOT Extras
(after! eglot
  (setq-default eglot-workspace-configuration
                '(:ltex-ls-plus (:language "en-US")))

  ;; Enable Grammar/ Spell check via eglot
  (require 'eglot-ltex-plus)
  (dolist (mode-entry eglot-ltex-plus-active-modes)
    (let* ((mode (if (consp mode-entry) mode-entry))
           (hook (intern (format "%s-hook" mode))))
      (add-hook hook #'eglot-ensure)))

  ;; Enable LLVM IR language server
  (add-to-list 'eglot-server-programs
               '(llvm-mode . ("llvm-ir-ls" "lsp"))))

;; LLVM IR Support
(add-to-list 'auto-mode-alist '("\\.ll\\'" . llvm-mode))
(add-hook 'llvm-mode-hook #'eglot-ensure)

;; Load scripts
(load! "lisp/scripts")

;;; config.el ends here
