return {
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                "snacks.nvim",
            },
        },
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "saghen/blink.cmp",
        },
    },
}
