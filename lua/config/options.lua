-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local os = vim.loop.os_uname().sysname
local vscode = vim.g.vscode
local opt = vim.opt

opt.timeoutlen = vscode and 1000 or 300 -- Lower than default (1000) to quickly trigger which-key
opt.ignorecase = true
opt.smartcase = true                          -- Case insensitive searching UNLESS /C or capital in search
opt.clipboard = "unnamedplus"
-- opt.shada = "!,'100,<50,s10,h,\"100,r/tmp/,r/private/"
opt.magic = false

if os == "Windows_NT" then
    opt.shell = "pwsh"
    opt.shellcmdflag = "-NoLogo -NoProfile -Command"
    opt.shellquote = ""
    opt.shellxquote = ""
end
