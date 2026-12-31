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
            vim.lsp.enable({
                "bashls",
                "clangd",
                "lua_ls",
                "neocmake",
                "rust_analyzer",
                "powershell_es",
            })
        end
    }
}
