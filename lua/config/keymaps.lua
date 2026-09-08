-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- This file is automatically loaded by lazyvim.config.init

-- DO NOT USE `LazyVim.safe_keymap_set` IN YOUR OWN CONFIG!!
-- use `vim.keymap.set` instead
local map = vim.keymap.set
local umap = vim.keymap.del
local f = vim.fn
-- vim.cmd('nmap j gj')
-- vim.cmd('nmap k gk')


map('n', '<leader>j', function()
    local count = vim.v.count
    local steps = count == 0 and 10 or count * 10
    vim.cmd('normal! ' .. steps .. 'j')
end )

map('n', '<leader>k', function()
    local count = vim.v.count
    local steps = count == 0 and 10 or count * 10
    vim.cmd('normal! ' .. steps .. 'k')
end )

map("n", "<leader>o", "o<Esc>k", { remap = false })
map("n", "<leader>O", "O<Esc>j", { remap = false })
map("n", "U", "<C-r>", { desc = "redo" })

if not vim.g.vscode then
  map("i", "jj", '<Esc>', { remap = false })
end

if vim.g.vscode then
  local C = require 'vscode-multi-cursor'
  local vscode = require 'vscode'
  local function toggle_cursor_surrounding_lines()
      local current = vscode.get_config("editor.cursorSurroundingLines")

      local next = current == 99 and 9 or 99
      print("changed", next)

      vscode.update_config(
          "editor.cursorSurroundingLines",
          next,
          "global"
      )
  end

  umap("n", "<leader>cd", { desc = "Line Diagnostics" })
  umap("n", "]d", { desc = "Next Diagnostic" })
  umap("n", "[d", { desc = "Prev Diagnostic" })

  -- map("i", "<C-l>", "<Right>", { remap = false })
  -- map("i", "<C-h>", "<Left>", { remap = false })
  -- map("i", "<C-;>", "<BS>", { remap = false })
  map("x", "y", "y`]", { remap = false })

  map("n", "<leader>aa", function()
    vscode.action("editor.action.inlineSuggest.commit")
  end)
  map("n", "<leader>zz", toggle_cursor_surrounding_lines, {
    desc = "Toggle cursor surrounding lines",
  })

  -- map({"n", "v"}, "<C-c>", "y" )
  -- map({"n", "x"}, "<leader>p", '"+p', { remap = false })
  -- map({"n", "x"}, "<leader>P", '"+P', { remap = false })

  -- map({"n", "x"}, "<leader>y", '"+y', { remap = false })
  -- map({"n", "x"}, "<leader>Y", '"+Y', { remap = false })

  map("n", "<leader>vb", function()
    vscode.action("workbench.action.toggleSidebarVisibility")
  end)

  map("n", "<leader>bc", function()
    vscode.action("references-view.showCallHierarchy")
  end)
  map("n", "<leader>br", function()
    vscode.action("references-view.findReferences")
  end)
  map("n", "<leader>bb", function()
    vscode.action("workbench.view.extension.bookmarks")
  end)
  map("n", "<leader>bs", function()
    vscode.action("workbench.view.extension.cspell-info-explorer")
  end)

  map("n", "<leader>ee", function()
    vscode.action("editor.action.inlineSuggest.hide")
  end)

  map("n", "<leader>dv", function()
    vscode.action("editor.debug.action.selectionToWatch")
  end)

  map('n', '<leader>fn', function()
    f.setreg('+', f.expand('%:t'))
  end, { desc = 'Copy filename' })
  map('n', '<leader>fN', function()
    f.setreg('+', f.expand('%:t:r'))
  end, { desc = 'Copy filename without extension' })

  map('n', '<leader>fp', function()
    vscode.action("copyFilePath")
  end, { desc = 'Copy filepath' })
  map('n', '<leader>fP', function()
    vscode.action("copyRelativeFilePath")
  end, { desc = 'Copy relative filepath' })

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
