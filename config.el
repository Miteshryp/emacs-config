;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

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
(setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

;; ==============================================================================
;; Ported nvim (AstroNvim) windowing shortcuts
;; ==============================================================================
;; Split panes: match nvim's `|` (vertical) and `\` (horizontal) in normal mode.
;; Uses evil-window-vsplit/split so the cursor follows into the new pane,
;; matching nvim's default `:vsplit` / `:split` behavior.
(map! :leader
      :desc "Split window right"   "|"  #'evil-window-vsplit
      :desc "Split window below"   "\\" #'evil-window-split)

;; Pane navigation: nvim's <C-h/j/k/l> moved to `SPC s <arrow>`
;; (keeps SPC s = search prefix, but adds arrow keys for window movement).
(after! windmove
  (map! :leader
        :desc "Move to left window"  "s <left>"  #'windmove-left
        :desc "Move to right window" "s <right>" #'windmove-right
        :desc "Move to window above" "s <up>"    #'windmove-up
        :desc "Move to window below" "s <down>"  #'windmove-down))

;; Treeview: nvim's `SPC e` (toggle explorer) → treemacs. `SPC t t` is the
;; "toggle" prefix's treemacs toggle, mirroring the nvim explorer trigger.
(map! :after treemacs
      :leader
      :desc "Toggle project sidebar" "t t" #'+treemacs/toggle
      :desc "Toggle explorer"        "e"   #'+treemacs/toggle)

;; Rename file/folder in treemacs with `r` (nvim/neo-tree style); `R` also works.
(map! :after treemacs
      :map treemacs-mode-map
      "r" #'treemacs-rename-file)


;; ==============================================================================
;; Restore Vim's single-character f/F/t/T motions
;; ==============================================================================
;; evil-snipe-override-mode rebinds f/F/t/T to a two-character search, which
;; breaks single-character motions like `dt<char>`, `f<char>`, `T<char>`, etc.
(remove-hook 'doom-first-input-hook #'evil-snipe-override-mode)


;; ==============================================================================
;; LaTeX: live PDF preview inside Emacs (pdf-tools + latexmk)
;; ==============================================================================
;; Render LaTeX output in an in-Emacs pdf-tools pane instead of Skim.
(setq +latex-viewers '(pdf-tools))

;; One-command live preview: continuous latexmk + pdf-tools viewer.
(after! latex
  (map! :map LaTeX-mode-map
        :localleader
        :desc "Live preview" "l" #'+latex/live-preview))

;; Refresh the PDF pane in real time as latexmk recompiles it.
(after! latex
  (defvar +latex--pdf-refresh-timer nil)

  (defun +latex--refresh-pdf-pane ()
    "Revert any pdf-view buffer whose file changed on disk."
    (dolist (buf (buffer-list))
      (when (and (buffer-live-p buf)
                 (eq (buffer-local-value 'major-mode buf) 'pdf-view-mode))
        (with-current-buffer buf
          (when-let ((file (buffer-file-name)))
            (when (and (file-exists-p file)
                       (not (verify-visited-file-modtime buf)))
              (ignore-errors (pdf-view-revert-buffer nil t))))))))

  (defun +latex--ensure-pdf-refresh-h ()
    "Start polling for PDF changes while editing LaTeX."
    (unless +latex--pdf-refresh-timer
      (setq +latex--pdf-refresh-timer
            (run-with-timer 0.5 0.5 #'+latex--refresh-pdf-pane))))

  (add-hook 'LaTeX-mode-hook #'+latex--ensure-pdf-refresh-h))


;; ==============================================================================
;; PDF viewer: zoom + text-copy bindings
;; ==============================================================================
;; pdf-view is in evil normal state, so the raw pdf-tools zoom keys (+/=/-/0)
;; are shadowed by evil motions. Rebind them here, plus browser-style
;; Ctrl+scroll-wheel zoom. (Copy text = drag-select with the mouse, then `y`.)
(after! pdf-tools
  ;; Open the PDF in a horizontal split (below the LaTeX source), not the
  ;; default side-by-side/vertical split.
  (setq pdf-sync-forward-display-action
        '(display-buffer-reuse-window display-buffer-below-selected))
  ;; `y` is bound by evil-collection to `evil-collection-pdf-yank`, which routes
  ;; the text through evil's register machinery (`evil-this-register`) and can
  ;; end up yanking the wrong content (e.g. the literal "%" register marker).
  ;; Route it to pdf-tools' own `pdf-view-kill-ring-save', which copies the
  ;; selected text layer straight to the kill-ring/clipboard.
  (map! :map pdf-view-mode-map
        :n "y" #'pdf-view-kill-ring-save)
  (map! :map pdf-view-mode-map
        :n "+" #'pdf-view-enlarge
        :n "=" #'pdf-view-enlarge
        :n "-" #'pdf-view-shrink
        :n "0" #'pdf-view-scale-reset)
  (define-key pdf-view-mode-map
              (kbd (format "<C-%s>" mouse-wheel-up-event))   #'pdf-view-enlarge)
  (define-key pdf-view-mode-map
              (kbd (format "<C-%s>" mouse-wheel-down-event)) #'pdf-view-shrink))

;; Horizontal trackpad/tilt-wheel scrolling (two-finger swipe) is off by default
;; in Emacs; enable it so you can pan a zoomed-in page left/right.
(setq mouse-wheel-tilt-scroll t)
;; Invert the horizontal scroll direction (natural/expected trackpad direction).
(setq mouse-wheel-flip-direction t)


;; ==============================================================================
;; Mermaid diagram rendering (needs `mmdc` on PATH: brew install mermaid-cli)
;; ==============================================================================
;; Standalone .mmd files: syntax highlighting + indentation + C-c C-c compile.
(use-package! mermaid-mode
  :mode "\\.mmd\\'")

;; Some packages added via `package!' only get their load-path set up during a
;; full startup (`doom-initialize-packages'). Re-add it so `doom/reload`
;; (SPC h r r) also picks them up, otherwise their autoloads fail with
;; "Cannot open load file".
(after! straight
  (dolist (pkg '("md-mode" "markdown-mermaid"))
    (add-to-list 'load-path (directory-file-name (straight--build-dir pkg)))))

;; Render ```mermaid fenced blocks in markdown: SPC m m.
(use-package! markdown-mermaid
  :commands markdown-mermaid-preview
  :init
  (map! :after markdown-mode
        :map markdown-mode-map
        :localleader
        :desc "Mermaid preview" "m" #'markdown-mermaid-preview))

;; Rendered Markdown reading view (pure-Elisp md-mode): SPC m r.
;; Toggles source (markdown-mode) <-> rendered read-only view.
;; In the rendered view: q = back to source, s = side-by-side, RET = follow
;; link, TAB = fold section, g = re-render, i = imenu, t = table of contents.
(use-package! md-mode
  :commands md-mode
  :init
  (map! :after markdown-mode
        :map markdown-mode-map
        :localleader
        :desc "Render/read document" "r" #'md-mode))

;; Org Babel: #+begin_src mermaid :file diagram.png  →  C-c C-c.
(use-package! ob-mermaid
  :after org)

(after! org
  (org-babel-do-load-languages 'org-babel-load-languages '((mermaid . t))))


;; ==============================================================================
;; Remote editing (TRAMP): edit + navigate remote directories over SSH
;; ==============================================================================
;; Doom's :emacs tramp module already enables caching, direct-async, and
;; memoization. The remaining tuning: use the snappier "sshx" method instead of
;; the default "ssh" (it uses a login shell on the remote, which also tends to
;; pick up the remote shell's PATH — important for finding language servers).
;; Revert to "ssh" if a host uses password auth and misbehaves.
;;
;; Usage:
;;   find-file or dired on:  /sshx:user@host:/path/to/dir
;;   ~/.ssh/config aliases work directly:  /sshx:myhost:/src
;;
;; LSP over TRAMP: with :tools lsp (lsp-mode) enabled, opening a remote file
;; starts the language server *on the remote host*. Requires that binary to be
;; installed remotely, plus the +lsp flag on the relevant :lang module
;; (e.g. (python +lsp)).
(after! tramp
  (setq tramp-default-method "sshx"))


;; --- Remote connection helpers: SPC r prefix ---
(defun +tramp/find-remote-file ()
  "Open a file on a remote host (TRAMP). Type `IP:/path` (TAB completes)."
  (interactive)
  (find-file (read-file-name "Remote file: " "/sshx:")))

(defun +tramp/browse-remote-dir ()
  "Browse a remote host's directory tree (TRAMP). Type `IP:/path` (TAB completes)."
  (interactive)
  (dired (read-file-name "Remote directory: " "/sshx:")))

(map! :leader
      (:prefix-map ("r" . "remote")
       :desc "Open remote file"  "f" #'+tramp/find-remote-file
       :desc "Browse remote dir" "d" #'+tramp/browse-remote-dir))


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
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
