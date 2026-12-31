local group = vim.api.nvim_create_augroup(
    "UserLspConfig",
    { clear = true }
)

local highlight_group = vim.api.nvim_create_augroup(
    "UserLspDocumentHighlight",
    { clear = true }
)

local completion_group = vim.api.nvim_create_augroup(
    "UserLspNativeCompletion",
    { clear = true }
)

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

        -- Information
        if client:supports_method("textDocument/inlayHint", event.buf) then
            map("n", "<leader>ch", function()
               local filter = { bufnr = event.buf }
               vim.lsp.inlay_hint.enable(
                   not vim.lsp.inlay_hint.is_enabled(filter),
                   filter
                )
            end, "Toggle inlay hints")
        end

        if client:supports_method("textDocument/documentHighlight", event.buf) then
            vim.api.nvim_clear_autocmds({
                group = highlight_group,
                buffer = event.buf
            })

            vim.api.nvim_create_autocmd("CursorHold", {
                group = highlight_group,
                buffer = event.buf,
                callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ "CursorMoved", "InsertEnter" }, {
                group = highlight_group,
                buffer = event.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end

        if client:supports_method("textDocument/codeLens", event.buf) then
            vim.lsp.codelens.enable(true, { bufnr = event.buf })

            map("n", "<leader>clr", function()
                vim.lsp.codelens.enable(true, { bufnr = event.buf })
            end, "Refresh code lenses")

            map("n", "<leader>cll", vim.lsp.codelens.run, "Run code lens")
        end

        if client:supports_method("textDocument/prepareCallHierarchy", event.buf) then
            map("n", "<leader>ci", vim.lsp.buf.incoming_calls, "Incoming calls")
            map("n", "<leader>co", vim.lsp.buf.outgoing_calls, "Outgoing calls")
        end
    end
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = completion_group,
    desc = "Enable native LSP completion",

    callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if not client then return end

        if client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(
                true,
                client.id,
                event.buf,
                {
                    autotrigger = true,
                }
            )
        end
    end
})

vim.api.nvim_create_autocmd("LspDetach", {
    group = group,
    desc = "Clean up LSP document highlighting",

    callback = function(event)
        local bufnr = event.buf
        local detaching_client_id = event.data.client_id

        for  client in vim.iter(vim.lsp.get_clients({ bufnr = bufnr })) do
            if client.id ~= detaching_client_id
                and client:supports_method(
                    "textDocument/documentHighlight",
                    bufnr
                )
            then
                return
            end
        end

        vim.api.vnim_buf_call(bufnr, vim.lsp.buf.clear_references)
        vim.api.nvim_clear_autocmds({
            group = highlight_group,
            buffer = bufnr,
        })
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
