local group = vim.api.nvim_create_augroup("UserLspConfig", {
    clear = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    desc = "Configure buffer-local LSP behavior",

    callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if not client then return end

        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, {
                buffer = event.buf,
                desc = desc,
            })
        end

        -- Navigation
        if client:supports_method("textDocument/definition", event.buf) then
            map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        end

        if client:supports_method("textDocument/declaration", event.buf) then
           map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
        end

        -- Code operations
        if client:supports_method("textDocument/rename", event.buf) then
            map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
        end

        if client:supports_method("textDocument/codeAction", event.buf) then
            map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
        end

        if client:supports_method("textDocument/signatureHelp", event.buf) then
            map("n", "<leader>cs", vim.lsp.buf.signature_help, "Signature help")
        end
    end
})

vim.lsp.enable({
    "bashls",
    "clangd",
    "lua_ls",
    "neocmake",
    "rust_analyzer",
    "powershell_es",
})
