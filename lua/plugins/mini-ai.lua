return {
  {
    "nvim-mini/mini.ai",
    event = "VeryLazy",
    version = "*",
    vscode = true,
    config = function()
      require("mini.ai").setup()
    end,
  },
}
