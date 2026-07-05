return {
    {
        "chrisgrieser/nvim-spider",
        vscode = true,
        opts = {
            skipInsignificantPunctuation = false,
            consistentOperatorPending = true,
            subwordMovement = true,
        },
        keys = {
            {
                "<leader>w",
                "<cmd>lua require('spider').motion('w')<CR>",
                mode = { "n", "o", "x" },
            },
            {
                "<leader>e",
                "<cmd>lua require('spider').motion('e')<CR>",
                mode = { "n", "o", "x" },
            },
            {
                "<leader>b",
                "<cmd>lua require('spider').motion('b')<CR>",
                mode = { "n", "o", "x" },
            },
            {
                "<leader>ge",
                "<cmd>lua require('spider').motion('ge')<CR>",
                mode = { "n", "o", "x" },
            },
        },
    },
}
