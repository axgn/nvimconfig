-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- This file is automatically loaded by lazyvim.config.init

-- DO NOT USE `LazyVim.safe_keymap_set` IN YOUR OWN CONFIG!!
-- use `vim.keymap.set` instead
local map = vim.keymap.set
local umap = vim.keymap.del


if vim.g.vscode then
  local C = require 'vscode-multi-cursor'
  local vscode = require 'vscode'
  umap("n", "<leader>cd", { desc = "Line Diagnostics" })
  umap("n", "]d", { desc = "Next Diagnostic" })
  umap("n", "[d", { desc = "Prev Diagnostic" })

  map("i", "<C-l>", "<Right>", { remap = false })
  map("i", "<C-h>", "<Left>", { remap = false })
  map("i", "<C-;>", "<BS>", { remap = false })
  map("x", "y", "y`]", { remap = false })

  map("n", "U", "<C-r>", { desc = "redo" })
  map("n", "<leader>aa", function()
    vscode.action("editor.action.inlineSuggest.commit")
  end)
  
  map("n", "<leader>o", "o<Esc>k", { remap = false })
  map("n", "<leader>O", "O<Esc>j", { remap = false })

  map("n", "<leader>vb", function()
    vscode.action("workbench.action.toggleSidebarVisibility")
  end)

  -- map("n", "<leader>gh", function()
  --   vscode.action("git.viewFileHistorygit.commit")
  -- end)
  -- map("n", "<leader>gc", function()
  --   vscode.action("git.commit")
  -- end)
  -- map("n", "<leader>gs", function()
  --   vscode.action("git.sync")
  -- end)
  -- map("n", "<leader>ar", function()
  --   vim.cmd('startinsert')
  --   vim.schedule(function()
  --     vscode.action('editor.action.inlineSuggest.acceptNextWord')
  --     vim.schedule(function()
  --       vim.cmd('stopinsert')
  --     end)
  --   end)
  -- vscode.action("editor.action.inlineSuggest.acceptNextWord")
  -- end)
  map({ "n", "i", "x" }, "<A-d>", function()
    C.addSelectionToNextFindMatch()
  end, { desc = "multi cursor next word" })
end
