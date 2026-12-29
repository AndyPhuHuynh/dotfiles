return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            vim.lsp.enable({
                "bashls",
                "clangd",
                "lua_ls",
                "neocmake",
                "rust_analyzer",
                "powershell_es",
            })
        end,
    }
}
