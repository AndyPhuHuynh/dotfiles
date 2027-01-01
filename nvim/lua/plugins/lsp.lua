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
    {
        "mason-org/mason.nvim",
        opts = {},
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            automatic_enable = true,
            ensure_installed = {
                "bashls",
                "clangd",
                "lua_ls",
                "neocmake",
                "rust_analyzer",
                "powershell_es",
            },
        },
    },
}
