-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
local opt = vim.opt

opt.shiftwidth = 4 -- Size of an indent
opt.tabstop = 4 -- Number of spaces tabs count for
opt.softtabstop = 4 -- Number of spaces a tab counts for while editing
opt.expandtab = true -- Use spaces instead of tabs

-- top bar
vim.opt.winbar = "%=%m %f"

-- do not conceal code blocks
vim.opt.conceallevel = 0

-- no auto pairs
vim.g.minipairs_disable = true
