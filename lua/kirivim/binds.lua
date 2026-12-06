vim.g.mapleader = " "

vim.keymap.set("n", "<leader>x", vim.cmd.Ex)
vim.keymap.set("n", "<leader>q", vim.cmd.quit)
vim.keymap.set("n", "<leader>Q", vim.cmd.bdelete)

vim.keymap.set("n", "<leader>H", vim.cmd.nohlsearch)

vim.keymap.set("n", "<leader>T", vim.cmd.term)
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
vim.keymap.set("t", "<C-^>", "<Esc>") -- Be able to send ESC for interactivity

-- Used to override undesired default binds (which can't be unbound)
local nop = function() end

-- Make "." (repeat last edit) less prone to accidental import
vim.keymap.set("n", ".", nop)
vim.keymap.set("n", "<leader>.", ".")

vim.keymap.set("i", "<C-@>", nop) -- <C-@> = <C-Space> = re-insert
