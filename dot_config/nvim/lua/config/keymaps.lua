-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- -- Redirect single-character deletes and changes to black hole register
vim.keymap.set({ "n", "v" }, "x", '"_x', { desc = "Delete char without copying" })
vim.keymap.set({ "n", "v" }, "X", '"_X', { desc = "Delete char backward without copying" })
vim.keymap.set({ "n", "v" }, "s", '"_s', { desc = "Substitute char without copying" })
vim.keymap.set("n", "r", '"_r', { desc = "Replace char without copying" })
