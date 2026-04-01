-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
--
local map = vim.keymap.set

-- Byt fönster direkt med Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })

map("n", "m", "zM", { desc = "Stäng alla folds" })
map("n", "M", "zR", { desc = "Öppna alla folds" })

map("n", "ö", "zc", { desc = "Stäng nuvarande fold" })
map("n", "Ö", "zo", { desc = "Öppna nuvarande fold" })
vim.keymap.set("n", "<leader>Rb", function()
  vim.cmd("terminal idf.py -B build.clang build")
end)
map("n", "å", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "ä", vim.lsp.buf.implementation, { desc = "Go to implementation" })
vim.keymap.set("n", "¨", vim.lsp.buf.code_action, { desc = "LSP Code Action" })
vim.keymap.set("n", "9d", function()
  vim.diagnostic.jump({ count = 1 })
end, { desc = "Nästa diagnostic" })

vim.keymap.set("n", "8d", function()
  vim.diagnostic.jump({ count = -1 })
end, { desc = "Föregående diagnostic" })
