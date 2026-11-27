# Doom Emacs — Shortcut Reference

A cheat-sheet of the keybindings relevant to a **coding / blogging / web-browsing**
workflow, extracted from your installed Doom Emacs (Emacs 31.1).

- Config dir: `~/.config/doom/` (private config)
- Doom install: `~/.config/emacs/` (framework) + `sources/doom+` (modules)
- Modules enabled: `evil +everywhere`, `corfu`, `vertico`, `treemacs`,
  `workspaces`, `snippets`, `fold`, `dired`, `undo`, `vc`, `syntax`,
  `eval`, `lookup`, `magit`, `tramp`, `lsp`, `emacs-lisp`, `sh`,
  `markdown`, `org`, `latex +fold`, `pdf`, `macos`,
  `default +bindings +smartparens`.
- `:emacs eww` is **commented out** in `init.el` — its bindings are listed at the
  end but are not currently active until you enable the module and run `doom sync`.

## Leader keys

| Key | Meaning |
|-----|---------|
| `SPC` | Leader key (Doom's `doom-leader-key`) |
| `SPC m` | Local leader (mode/context-specific commands, `doom-localleader-key`) |
| `SPC :` | `M-x` (run any command) |
| `SPC u` | Universal argument (replaces `C-u` in evil) |
| `SPC h b b` | Interactive keybinding browser (doom/describe-bindings) |

> Everything below uses the `SPC` leader. In evil "normal" mode, `m` in the local
> leader tables is the same as `SPC m`.

---

## 1. General / Global

### Top-level leader

| Key | Action |
|-----|--------|
| `SPC .` | Find file |
| `SPC ,` | Switch buffer (`SPC <` when workspaces are on) |
| `SPC \`` | Switch to last buffer |
| `SPC SPC` | Find file in project |
| `SPC /` | Search project (ripgrep) |
| `SPC *` | Search project for symbol at point |
| `SPC '` | Resume last search (vertico-repeat) |
| `SPC RET` | Jump to bookmark |
| `SPC x` | Toggle scratch buffer |
| `SPC X` | Org capture |
| `SPC ;` | Eval expression |
| `SPC h` | Help prefix |
| `SPC w` | Window prefix (see §3) |

### Help (`SPC h`)

| Key | Action |
|-----|--------|
| `SPC h b` | List keybindings |
| `SPC h d d` | Doom documentation |
| `SPC h d k` | Doom keybinding docs |
| `SPC h d m` | Doom module index |
| `SPC h r r` | Reload Doom (and private config) |
| `SPC h f` | Describe function (helpful) |
| `SPC h v` | Describe variable (helpful) |
| `SPC h k` | Describe key |
| `SPC h m` | Describe mode |
| `SPC h e` | View messages buffer |

### File (`SPC f`)

| Key | Action |
|-----|--------|
| `SPC f f` | Find file |
| `SPC f F` | Find file from here (recursive) |
| `SPC f d` | Open directory (dired) |
| `SPC f r` | Recent files |
| `SPC f R` | Rename/move file |
| `SPC f s` | Save file |
| `SPC f S` | Save file as |
| `SPC f c` | Copy file |
| `SPC f D` | Delete file |
| `SPC f y` | Copy (yank) file path |
| `SPC f Y` | Copy path relative to project |
| `SPC f p` / `P` | Open / browse private config |
| `SPC f e` / `E` | Open / browse `~/.config/emacs` |
| `SPC f u` / `U` | Sudo find-file / sudo this file |

### Buffer (`SPC b`)

| Key | Action |
|-----|--------|
| `SPC b b` | Switch buffer (`B` when workspaces on) |
| `SPC b d` / `k` | Kill current buffer |
| `SPC b K` | Kill all buffers |
| `SPC b s` / `S` | Save buffer / save all |
| `SPC b n` / `p` | Next / previous buffer |
| `SPC b [` / `]` | Previous / next buffer |
| `SPC b r` / `R` | Revert / rename buffer |
| `SPC b m` / `M` | Set / delete bookmark |
| `SPC b i` | ibuffer |
| `SPC b N` | New empty buffer |
| `SPC b O` | Kill other buffers |
| `SPC b c` / `C` | Clone buffer (indirect) |
| `SPC b x` / `X` | Scratch buffer (open / switch) |
| `SPC b z` / `Z` | Bury / kill buried buffers |
| `SPC b y` | Yank buffer contents |
| `SPC b l` | Switch to last buffer |

### Quit / session (`SPC q`)

| Key | Action |
|-----|--------|
| `SPC q q` | Quit Emacs |
| `SPC q Q` | Quit without saving |
| `SPC q r` | Restart Emacs |
| `SPC q s` / `l` | Quick-save / quick-load session |
| `SPC q S` / `L` | Save / load session to file |

---

## 2. Navigation & Lookup (coding)

Evil "normal" mode defaults (from `:tools lookup`):

| Key | Action |
|-----|--------|
| `gd` | Jump to definition |
| `gD` | Jump to references |
| `gI` | Find implementations |
| `gf` | Open file/URL at point |
| `K` | Look up documentation |
| `gO` | Imenu (jump to symbol) |
| `gr` | Eval region |
| `gR` | Eval buffer (visual: replace region) |
| `gp` | Reselect last paste |
| `gc` | Comment operator |
| `gx` | Exchange operator |
| `g=` / `g-` | Increment / decrement number |
| `C-o` / `C-i` | Jump backward / forward |

vim-unimpaired-style motion:

| Key | Action |
|-----|--------|
| `[e` / `]e` | Previous / next error |
| `[d` / `]d` | Previous / next diff hunk |
| `[t` / `]t` | Previous / next TODO (hl-todo) |
| `[h` / `]h` | Previous / next heading |
| `[m` / `]m` | Previous / next method |
| `[c` / `]c` | Previous / next comment |
| `[b` / `]b` | Previous / next buffer |
| `[f` / `]f` | Previous / next file |
| `[ SPC` / `] SPC` | Insert newline above / below |

### Code prefix (`SPC c`)

| Key | Action |
|-----|--------|
| `SPC c c` / `C` | Compile / recompile |
| `SPC c d` / `D` | Jump to definition / references |
| `SPC c i` | Find implementations |
| `SPC c t` | Find type definition |
| `SPC c k` | Jump to documentation |
| `SPC c e` | Evaluate buffer/region |
| `SPC c E` | Evaluate & replace region |
| `SPC c s` | Send buffer/region to REPL |
| `SPC c f` | Format buffer/region |
| `SPC c w` / `W` | Delete trailing whitespace / newlines |
| `SPC c x` | List errors (diagnostics) |

### Search (`SPC s`)

| Key | Action |
|-----|--------|
| `SPC s b` | Search buffer (consult-line) |
| `SPC s B` | Search all open buffers |
| `SPC s d` / `D` | Search cwd / other directory |
| `SPC s p` / `P` | Search project / other project |
| `SPC s s` | Search buffer |
| `SPC s S` | Search buffer for thing at point |
| `SPC s i` / `I` | Imenu / imenu all buffers |
| `SPC s f` | Locate file |
| `SPC s m` | Jump to bookmark |
| `SPC s l` | Jump to visible link (link-hint) |
| `SPC s L` | Jump to link (ffap) |
| `SPC s j` | Jump list |
| `SPC s r` | Marks |
| `SPC s u` | Undo history (vundo) |
| `SPC s o` / `O` | Look up online / online (with prompt) |
| `SPC s k` / `K` | Look up in local / all docsets |
| `SPC s t` / `T` | Dictionary / thesaurus |

### Completion (corfu + vertico)

Insert mode / in-buffer:

| Key | Action |
|-----|--------|
| `C-SPC` (or `C-@`) | Completion-at-point |
| `C-n` / `C-p` | Next / previous candidate |
| `TAB` | Indent / expand / next field |

Corfu popup (while the completion menu is open):

| Key | Action |
|-----|--------|
| `C-j` / `C-k` | Next / previous candidate |
| `C-SPC` | Insert separator |
| `C-u` / `C-d` | Scroll candidates |
| `C-h` | Toggle popup info (corfu-popupinfo) |

Vertico (minibuffer):

| Key | Action |
|-----|--------|
| `C-j` / `C-k` | Next / previous candidate |
| `C-S-r` | Repeat last search (vertico-repeat) |
| `M-n` / `M-p` | History / next from input |

---

## 3. Windows, Workspaces & Sidebar

### Window prefix (`SPC w` — evil-window-map)

| Key | Action |
|-----|--------|
| `SPC w v` | Vertical split (`:vsplit`) |
| `SPC w s` | Horizontal split (`:split`) |
| `SPC w h` / `j` / `k` / `l` | Move to window |
| `SPC w w` | Other window |
| `SPC w o` | Delete other windows |
| `SPC w c` / `q` | Close window |
| `SPC w =` | Balance windows |
| `SPC w H` / `J` / `K` / `L` | Move window |
| `SPC w u` / `U` | Undo / redo window config (winner) |

### Workspaces (`SPC TAB`)

| Key | Action |
|-----|--------|
| `SPC TAB TAB` | Display tab bar |
| `SPC TAB .` | Switch workspace |
| `SPC TAB \`` | Last workspace |
| `SPC TAB n` / `N` | New / new named workspace |
| `SPC TAB r` | Rename workspace |
| `SPC TAB d` | Kill workspace |
| `SPC TAB R` | Restore last session |
| `SPC TAB [` / `]` | Previous / next workspace |
| `SPC TAB 1`–`9`, `0` | Switch to workspace N |
| `gt` / `gT` | Next / previous workspace (normal) |
| `]w` / `[w` | Switch right / left workspace |

### Sidebar / project drawer

| Key | Action |
|-----|--------|
| `SPC o p` | Toggle treemacs (project sidebar) |
| `SPC o P` | Find file in sidebar |
| `SPC o -` | Dired (jump) |
| `SPC p p` | Switch project |
| `SPC p f` | Find file in project |

---

## 4. Git & Version Control

### Git prefix (`SPC g`)

| Key | Action |
|-----|--------|
| `SPC g g` | Magit status |
| `SPC g G` | Magit status here |
| `SPC g /` | Magit dispatch |
| `SPC g .` | Magit file dispatch |
| `SPC g b` | Branch checkout |
| `SPC g B` | Blame |
| `SPC g C` | Clone |
| `SPC g F` | Fetch |
| `SPC g L` | Log buffer file |
| `SPC g S` / `U` | Stage / unstage file |
| `SPC g D` | Delete file |
| `SPC g R` | Revert file |
| `SPC g t` | Git time machine |
| `SPC g r` / `s` | Revert / stage hunk at point |
| `SPC g [` / `]` | Previous / next hunk |
| `SPC g y` / `Y` | Copy link to remote / homepage |
| `SPC g f f` | Find file (magit) |
| `SPC g f c` | Show commit |
| `SPC g o o` | Open file/region in browser |
| `SPC g c c` | Commit |
| `SPC g c b` | Create branch |

### Magit status buffer

| Key | Action |
|-----|--------|
| `q` / `Q` | Quit / quit all |
| `[` / `]` | Previous / next section sibling |
| `gr` / `gR` | Refresh / refresh all |
| `TAB` | Toggle section |

---

## 5. Evaluation & REPL

| Key | Action |
|-----|--------|
| `SPC c e` | Evaluate buffer/region |
| `SPC c E` | Evaluate & replace region |
| `SPC c s` | Send to REPL |
| `SPC o r` | Open REPL (other window) |
| `SPC o R` | Open REPL (same window) |
| `M-r` | Evaluate buffer |
| `gr` / `gR` | Eval region / buffer (normal mode) |

### Emacs Lisp local leader (`SPC m`)

| Key | Action |
|-----|--------|
| `SPC m b` | Set working buffer |
| `SPC m m` | Expand macro (macrostep) |
| `SPC m d f` / `F` | Instrument defun on / off (edebug) |
| `SPC m e b` / `d` / `e` / `r` / `l` | Eval buffer / defun / last-sexp / region / load-library |
| `SPC m g f` / `v` / `l` | Find function / variable / library |
| `SPC m t t` / `a` / `s` | Run buttercup tests (file / project / at point) |

---

## 6. Editing: Snippets, Folding, Whitespace

### Snippets

| Key | Action |
|-----|--------|
| `TAB` | Expand snippet / jump to next field |
| `SPC i s` | Insert snippet (yas-insert-snippet) |
| `SPC & n` / `i` | New / insert snippet |
| `SPC & /` | Visit global snippet file |
| `SPC & r` | Reload snippets |
| `C-TAB` | Expand auto-yasnippet (insert) / create (normal/visual) |

### Folding

| Key | Action |
|-----|--------|
| `z a` | Toggle fold |
| `z c` / `z o` | Close / open fold |
| `z f` / `z F` | Create fold / fold line (vimish) |
| `z d` / `z E` | Delete fold / all folds |
| `z m` / `z r` | Fold more / reveal more |
| `z M` / `z R` | Close / open all folds |
| `z j` / `z k` | Next / previous fold |
| `SPC C-f f` | Toggle fold (leader) |
| `SPC C-f u` / `C-a C-u` | Open / open all |
| `SPC C-f C-a C-f` | Close all |

### Toggle prefix (`SPC t`)

| Key | Action |
|-----|--------|
| `SPC t l` | Line numbers |
| `SPC t w` | Soft line wrapping (visual-line-mode) |
| `SPC t r` | Read-only mode |
| `SPC t f` | Flycheck mode |
| `SPC t c` | Fill-column indicator |
| `SPC t F` | Frame fullscreen |
| `SPC t b` | Big font mode |

---

## 7. Blogging — Org Mode

### Global Org / notes

| Key | Action |
|-----|--------|
| `SPC X` | Org capture |
| `SPC n a` | Org agenda |
| `SPC n n` | Org capture |
| `SPC n t` | Todo list |
| `SPC n m` | Tags search |
| `SPC n s` / `S` | Search notes / headlines |
| `SPC n f` / `F` | Find file in notes / browse notes |
| `SPC n l` | Store link |
| `SPC n c` / `C` | Toggle last / cancel clock |
| `SPC n o` | Go to active clock |
| `SPC o a` | Org agenda (open prefix) |
| `SPC o A` | Org agenda |

### Org local leader (`SPC m`)

| Key | Action |
|-----|--------|
| `SPC m '` | Edit special (src block) |
| `SPC m .` | Go to heading (consult-org-heading) |
| `SPC m /` | Go to agenda heading (consult-org-agenda) |
| `SPC m e` | Export dispatch |
| `SPC m A` | Archive subtree |
| `SPC m t` / `T` | Set TODO / todo list |
| `SPC m q` | Set tags |
| `SPC m o` | Set property |
| `SPC m n` | Store link |
| `SPC m f` | Footnote action |
| `SPC m h` | Toggle heading |
| `SPC m i` | Toggle item |
| `SPC m x` | Toggle checkbox |
| `SPC m k` / `K` | Remove result / result blocks |
| `SPC m #` | Update statistics cookies |
| `SPC m *` / `-` | Recalculate list / table |

### Org sub-prefixes (`SPC m …`)

| Prefix | Highlights |
|--------|-----------|
| `SPC m b` | Tables: `a` align, `c` create, `e` edit field, `f` formulas, `s` sort, `r` recalc; `b i c/r/h` insert col/row/hline; `b d c/r` delete col/row |
| `SPC m c` | Clock: `i` in, `o` out, `c` cancel, `g` goto, `l` toggle last, `r` resolve, `R` report |
| `SPC m d` | `d` deadline, `s` schedule, `t` timestamp |
| `SPC m g` | `g` goto heading, `i` id goto, `c` clock goto, `v` visible |
| `SPC m l` | Links: `l` insert, `s` store, `d` remove, `i` id store, `t` toggle display, `y` yank |
| `SPC m P` | Publish: `a` all, `f` file, `p` project |
| `SPC m r` | Refile: `r` refile, `R` reverse, `f` to file, `o` other window, `v` visible |
| `SPC m s` | Subtree: `d` cut, `h`/`l` promote/demote, `j`/`k` move down/up, `n` narrow, `N` widen, `A` archive |
| `SPC m p` | Priority: `p` set, `u`/`d` up/down |
| `SPC m a` | Attachments: `a` attach, `n` new, `o` open, `d` delete, `l` attach & link |

### Org editing & motion (evil-org)

| Key | Action |
|-----|--------|
| `RET` | Do-what-I-mean at point |
| `S-RET` | Insert item below (shift-return) |
| `C-RET` / `C-S-RET` | Insert item below / above |
| `C-M-RET` | Insert subheading |
| `TAB` / `S-TAB` | Cycle fold / cycle all |
| `]h` / `[h` | Next / previous heading (same level) |
| `]l` / `[l` | Next / previous link |
| `]c` / `[c` | Next / previous src block |
| `M-left` / `M-right` | Promote / demote heading |
| `M-up` / `M-down` | Move heading up / down |
| `gQ` | Reformat at point |
| `z a` / `z c` / `z o` | Toggle / close / open fold |
| `z r` / `z R` | Reveal / open all folds |
| `z m` / `z M` | Hide / close all folds |
| `z i` | Toggle inline images |

### Org agenda (`SPC m` inside agenda)

| Key | Action |
|-----|--------|
| `C-SPC` | Show & scroll |
| `SPC m d d` / `s` | Deadline / schedule |
| `SPC m c i` / `o` | Clock in / out |
| `SPC m p p` / `u` / `d` | Priority set / up / down |
| `SPC m q` | Set tags |
| `SPC m r` | Refile |

---

## 8. Blogging — Markdown

### Local leader (`SPC m`)

| Key | Action |
|-----|--------|
| `SPC m '` | Edit code block |
| `SPC m o` | Open / preview in browser |
| `SPC m p` | Preview |
| `SPC m e` | Export |
| `SPC m m` | Render mermaid block at point (markdown-mermaid) — *custom* |
| `SPC m r` | Render/read document (md-mode; `q` returns to source) — *custom* |

Insert prefix (`SPC m i`):

| Key | Action |
|-----|--------|
| `SPC m i T` | Table of contents |
| `SPC m i 1`–`6` | Heading 1–6 |
| `SPC m i i` | Image |
| `SPC m i l` | Link |
| `SPC m i b` / `e` | Bold / italic |
| `SPC m i c` | Inline code |
| `SPC m i C` | GFM code block |
| `SPC m i t` | Table |
| `SPC m i s` | Strikethrough |
| `SPC m i q` | Blockquote |
| `SPC m i Q` | Blockquote region |
| `SPC m i f` | Footnote |
| `SPC m i w` | Wiki link |
| `SPC m i [ ` | GFM checkbox |
| `SPC m i -` | Horizontal rule |

Toggle prefix (`SPC m t`):

| Key | Action |
|-----|--------|
| `SPC m t e` | Inline LaTeX |
| `SPC m t f` | Code highlights |
| `SPC m t i` | Inline images |
| `SPC m t l` | URL hiding |
| `SPC m t m` | Markup hiding |
| `SPC m t w` | Wiki links |
| `SPC m t x` | GFM checkbox |

### Motion (evil-markdown)

| Key | Action |
|-----|--------|
| `TAB` / `S-TAB` | Cycle / shift-tab |
| `]h` / `[h` | Next / previous heading |
| `]p` / `[p` | Demote / promote |
| `]l` / `[l` | Next / previous link |
| `M-r` | Browse URL of file |
| `M-*` | Insert list item (insert) |
| `M-b` / `M-i` | Bold / italic (insert) |

---

## 9. Web Browsing

Web access in Doom mostly works by delegating to your system browser or using
Emacs' built-in browser (eww).

| Key | Action |
|-----|--------|
| `SPC o b` | Open file/URL in default browser (browse-url-of-file) |
| `SPC s o` / `O` | Look up symbol online / online (with prompt) |
| `K` / `SPC c k` | Documentation lookup (often web) |
| `SPC s l` | Jump to visible link (link-hint) |
| `SPC s L` | Jump to link at point (ffap) |
| `gf` | Open file/URL at point |

> `+lookup/online` (bound to `SPC s o`) searches Google, DuckDuckGo, Wikipedia,
> MDN, StackOverflow, DevDocs, GitHub, etc.

### eww — *module currently disabled*

`;;(eww)` is commented out in `~/.config/doom/init.el`. Enable it and run
`doom sync` to use these bindings:

| Key | Action |
|-----|--------|
| `C-RET` | Open link in other window |
| `y y` | Copy current URL |
| `z j` / `z k` | Increase / decrease font |
| `SPC m e` | Open in external browser |
| `SPC m b` | Switch to eww buffer |
| `SPC m l` | Jump to link on page |
| `SPC m t r` / `c` / `f` / `i` | Toggle readable / colors / fonts / images |
| `SPC m y y` | Copy URL |
| `SPC m y o` | Copy link for Org |

Default eww keys (available in any eww buffer):

| Key | Action |
|-----|--------|
| `g` | Go to URL |
| `&` | Browse URL |
| `s` | Search |
| `b` / `f` | Back / forward |
| `n` / `p` | Next / previous |
| `H` / `L` | History |
| `q` | Quit |

---

## 10. Custom bindings (ported from AstroNvim)

Defined in `~/.config/doom/config.el`:

| Key | Action |
|-----|--------|
| `SPC \|` | Split window right (`:vsplit`) |
| `SPC \` | Split window below (`:split`) |
| `SPC s <left>` / `<right>` / `<up>` / `<down>` | Move between windows |
| `SPC t t` | Toggle treemacs |
| `SPC e` | Toggle explorer (treemacs) |

---

## 11. LaTeX — Live PDF Rendering

Live preview inside Emacs via `:lang latex` (AUCTeX + `latexmk` continuous
compile) and `:tools pdf` (pdf-tools). On macOS, `+latex-viewers` is set to
`pdf-tools` so the PDF renders in-Emacs rather than in Skim.

### Local leader (`SPC m`)

| Key | Action |
|-----|--------|
| `SPC m l` | Start/refresh live preview (continuous latexmk + pdf-tools) — *custom binding* |
| `SPC m v` | View PDF (`TeX-view`) |
| `SPC m c` | Compile once (`+latex/compile`) |
| `SPC m a` | Run full sequence — latex → bibtex → latex → view (`TeX-command-run-all`) |
| `SPC m m` | Run a command (choose from AUCTeX's command list) |
| `SPC m p` | Preview equation/environment at point inline (preview-latex) |
| `SPC m P` | Un-preview at point |
| `SPC m ;` | RefTeX table of contents |
| `SPC m f` / `F` | Fold / unfold paragraph (`+fold`) |
| `SPC m C-f` | Unfold whole buffer (`+fold`) |

### One-time setup

| Command | Purpose |
|---------|---------|
| `M-x pdf-tools-install` | (Re)build the `epdfinfo` helper if it ever stops working |

---

## 12. Remote Editing (TRAMP)

Edit and navigate files on remote hosts over SSH. Method is `sshx`
(`~/.config/doom/config.el`); `~/.ssh/config` host aliases work directly.

### Remote prefix (`SPC r`)

| Key | Action |
|-----|--------|
| `SPC r f` | Open a remote file (TRAMP host completion) — *custom binding* |
| `SPC r d` | Browse a remote directory (dired over TRAMP) — *custom binding* |

### Remote paths

| Path | What it does |
|------|--------------|
| `/sshx:user@host:/path/file` | Edit a remote file (`C-x C-f` / `SPC f f`) |
| `/sshx:user@host:/path/dir/` | Browse a remote directory (dired) |
| `/sshx:alias:/path` | `~/.ssh/config` alias as the host |

### LSP over TRAMP

With `:tools lsp` (lsp-mode) enabled, opening a remote file starts the language
server **on the remote host** — requires that binary installed remotely, plus
`+lsp` on the relevant `:lang` module (e.g. `(python +lsp)`).
