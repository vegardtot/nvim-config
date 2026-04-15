local map = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Write buffer" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<c-k>", "<cmd>wincmd k<cr>", { desc = "Move to window above" })
map("n", "<c-j>", "<cmd>wincmd j<cr>", { desc = "Move to window below" })
map("n", "<c-h>", "<cmd>wincmd h<cr>", { desc = "Move to window left" })
map("n", "<c-l>", "<cmd>wincmd l<cr>", { desc = "Move to window right" })
