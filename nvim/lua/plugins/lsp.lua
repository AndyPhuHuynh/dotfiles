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
        config = function()
            -- Enable lsps that aren't auto-enabled
            -- These lsps are not installed via Mason
            vim.lsp.enable({
                "ocamllsp",
                "rust_analyzer",
            })
        end,
    },
}
