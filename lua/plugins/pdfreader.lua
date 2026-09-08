return {
    {
    "r-pletnev/pdfreader.nvim",
        lazy = false,
        enabled = false,
        dependencies = {
            "folke/snacks.nvim",      -- 用于图像渲染
            "nvim-telescope/telescope.nvim", -- 用于选择器
        },
        config = function()
            require("pdfreader").setup()
        end,
    }
}
