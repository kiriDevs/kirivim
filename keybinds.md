# kiriVim Keybinds

This file documents *all* changes kiriVim applies to `nvim`s default keymap
(unless I forgot to update it at some point).


- [Added Keybinds](#added-keybinds)
- [Removed / NoOp-Overridden Keybinds](#removed---noop-overridden-keybinds)

## Added Keybinds

While kiriVim aims to keep the keymap close to default, it does add keybinds
for many plugin actions, and a couple things I personally think are convenient.

> [!TIP]
> kiriVim's default `<leader>` key is ` ` (space).

> [!TIP]
> `mode` = `cmp` means "when `nvim-cmp`s auto-complete popup is active"

mode     | bind              | result
-------- | ----------------- | -------------------------------------------------
normal   | `<leader>x`       | `:Ex` (opens `netrw` explorer)
normal   | `<leader>q`       | `:q` (closes the current buffer)
normal   | `<leader>Q`       | `:bdelete` (deletes the current buffer)
normal   | `<leader>H`       | `:nohlsearch` (stops highlighting search results)
normal   | `<leader>t`       | `:term` (opens a terminal buffer)
normal   | `<leader>u`       | `:UndotreeToggle` (Toggles an undotree pane)
normal   | `<leader><Tab>u`  | Jump to existing undotree pane
normal   | `<leader>sf`      | Opens Telescope to *s*earch for *f*iles
normal   | `<leader>ss`      | Opens Telescope's live-grep menu
normal   | `<leader>sb`      | Opens Telescope to *s*earch through *b*uffers
normal   | `<leader>sh`      | Opens Telescope to *s*earch through *h*elp
normal   | `<leader>tf`      | Opens Neo*t*ree on *f*ilesystem source
normal   | `<leader>tb`      | Opens Neo*t*ree on *b*uffer source
normal   | `<leader>tg`      | Opens Neo*t*ree on *g*it_status source
normal   | `<leader>ts`      | Opens Neo*t*ree on document_*s*ymbols source
normal   | `<leader><Tab>t`  | Jump to existing Neotree pane
normal   | `<leader>dg`      | Display diagnostics float(ing window)
cmp      | `<C-k>`           | Selects previous completion item
cmp      | `<C-j>`           | Selects next completion item
cmp      | `<C-S-k>`         | Scroll selected element documentation up
cmp      | `<C-S-j>`         | Scroll selected element documentation down
cmp      | `<C-l>`           | Confirms selectied completion item
terminal | `<Esc>`           | `<C-\><C-n>` (exits TERMINAL mode)
terminal | `<C-^>`           | Sends `<Esc>` to the terminal

## Removed / NoOp-Overridden Keybinds

These are all default keybinds kiriVim either removes (`vim.keymap.del`), or overrides
with a no-op (`function() end`) if they are built-in. The reason for this
generally is that I, personally, find them to be annoying, i.e. because of
common (or very "annoying to recover from") accidental triggers.

> [!IMPORTANT]
> Added keybinds can imply that other keybinds have been overriden, resulting
> in effective removal without being listed here.

mode   | bind     | reason
------ | -------- | ------------------------------------------------------------
normal | `.`      | `:` is shift+`.` on `de` keyboards; sometimes my `shift` timing is slightly off, resulting in a `.` trigger when I just wanted `:`.
insert | `<C-@>`  | `<C-Space>` is interpreted in the same way as `<C-@>`, resulting in `<C-@>` (re-insert last inserted text). Can happen when releasing `CTRL` too late after applying a `nvim-cmp` suggestion with `<C-l>`.

<!-- vim: set colorcolumn=100 nowrap : -->
