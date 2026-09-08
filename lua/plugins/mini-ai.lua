local f = vim.fn

return {
  {
    "nvim-mini/mini.ai",
    event = "VeryLazy",
    version = "*",
    vscode = true,
    config = function()
      require("mini.ai").setup({
        custom_textobjects = {
          e = function()
            return {
              from = { line = 1, col = 1 },
              to = { line = f.line("$"), col = f.col("$") },
            }
          end,
        },
      })
    end,
  },
}
