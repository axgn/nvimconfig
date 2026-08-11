-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local os = vim.loop.os_uname().sysname

vim.opt.timeoutlen = vim.g.vscode and 1000 or 300 -- Lower than default (1000) to quickly trigger which-key
vim.opt.smartcase = true                          -- Case insensitive searching UNLESS /C or capital in search
-- vim.opt.shada = "!,'100,<50,s10,h,\"100,r/tmp/,r/private/"

if os == "Windows_NT" then
    vim.opt.shell = "pwsh"
    vim.opt.shellcmdflag = "-NoLogo -NoProfile -Command"
    vim.opt.shellquote = ""
    vim.opt.shellxquote = ""
end
