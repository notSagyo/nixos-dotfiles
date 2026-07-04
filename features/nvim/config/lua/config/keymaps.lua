-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = LazyVim.safe_keymap_set

-- Recenter on scroll
map({ "n", "x" }, "<C-d>", "<C-d>zz")
map({ "n", "x" }, "<C-u>", "<C-u>zz")

-- Try to solve a selected arithmetic expression or anywhere in the current line 2^4
vim.keymap.set({ "n", "i", "v" }, "<A-c>", require("utils.solve_inline").go, { desc = "Solve arithmetic expression" })
