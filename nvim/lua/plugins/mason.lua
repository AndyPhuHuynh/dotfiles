return {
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
                "powershell_es",
            },
        },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = {
            "mason-org/mason.nvim"
        },
        opts = {
            ensure_installed = {
                "clang-format",
                "cmakelang",
                "shfmt",
                "stylua",
            },
            auto_update = false,
            run_on_start = true,
        },
    },
}
