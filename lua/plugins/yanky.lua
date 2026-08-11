return {
  {
    "gbprod/yanky.nvim",
    dependencies = {
      "kkharji/sqlite.lua",
    },
    enabled = false,
    -- vscode = true,
    opts = {},
    keys = {
      {
        "[y",
        "<Plug>(YankyPreviousEntry)",
        desc = "Previous yank",
      },
      {
        "]y",
        "<Plug>(YankyNextEntry)",
        desc = "Next yank",
      },
      {
        "p",
        "<Plug>(YankyPutAfter)",
        desc = "Put after",
      },
      {
        "P",
        "<Plug>(YankyPutBefore)",
        desc = "Put before",
      },
    },
  },
}
