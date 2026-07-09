-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- This file is automatically loaded by lazyvim.config.init

-- DO NOT USE `LazyVim.safe_keymap_set` IN YOUR OWN CONFIG!!
-- use `vim.keymap.set` instead
local map = vim.keymap.set
local umap = vim.keymap.del

local C = require 'vscode-multi-cursor'

if vim.g.vscode then
  umap("n", "<leader>cd", { desc = "Line Diagnostics" })
  umap("n", "]d", { desc = "Next Diagnostic" })
  umap("n", "[d", { desc = "Prev Diagnostic" })
  map("n", "U", "<C-r>", { desc = "redo" })
  -- map({ "n", "i", "x" }, "gb", function()
  --   require("vscode-multi-cursor").addSelectionToNextFindMatch()
  -- end, { desc = "multi cursor next word" })
end
