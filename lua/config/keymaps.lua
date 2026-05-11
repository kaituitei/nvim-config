-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--

local Map = vim.keymap.set
local set = vim.opt
local defaults = { noremap = true, silent = true }

vim.g.mapleader = " "

-- LSP
vim.keymap.set("n", "<leader>gd", ":lua vim.lsp.buf.definition()<CR>")
vim.keymap.set("n", "<leader>gi", ":lua vim.lsp.buf.implementation()<CR>")
vim.keymap.set("n", "K", ":lua vim.lsp.buf.hover()<CR>")
vim.keymap.set("n", "<leader>rn", ":lua vim.lsp.buf.rename()<CR>")
vim.keymap.set("n", "<leader>gr", ":lua vim.lsp.buf.references()<CR>")

Map('n', '<S-TAB>', ':BufferLineCyclePrev<CR>')
Map('n', '<TAB>', ':BufferLineCycleNext<CR>')

-- move around window
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- move around in insert mode
vim.keymap.set("i", "<C-h>", "<C-o>h", { desc = "Move to left window" })
vim.keymap.set("i", "<C-j>", "<C-o>j", { desc = "Move to below window" })
vim.keymap.set("i", "<C-k>", "<C-o>k", { desc = "Move to above window" })
vim.keymap.set("i", "<C-l>", "<C-o>l", { desc = "Move to right window" })

Map("v", "<", "<gv")
Map("v", ">", ">gv")

-- terminal keymap
vim.keymap.set("t", "<C-x>", "<C-\\><C-n>>")

