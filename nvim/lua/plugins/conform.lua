local function format_toggle(args)
    if args.bang then
        vim.b.disable_autoformat = not vim.b.disable_autoformat
        vim.notify("Buffer autoformat: " .. (vim.b.disable_autoformat and "disabled" or "enabled"))
    else
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify("Global autoformat: " .. (vim.g.disable_autoformat and "disabled" or "enabled"))
    end
end

return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },

    init = function()
        vim.api.nvim_create_user_command("FormatToggle", format_toggle, {
            bang = true,
            desc = "Toggle automatic formating",
        })
    end,

    keys = {
        {
            "<leader>cf",
            function()
                require("conform").format({
                    async = false,
                    lsp_format = "fallback",
                })
            end,
            mode = { "n", "x" },
            desc = "Format code",
        },
        {
            "<leader>tf",
            "<cmd>FormatToggle<CR>",
            desc = "Toggle global autoformat",
        },
        {
            "<leader>tF",
            "<cmd>FormatToggle!<CR>",
            desc = "Toggle buffer autoformat",
        },
    },

    opts = {
        formatters_by_ft = {
            c = { "clang_format" },
            cpp = { "clang_format" },
            cmake = { "cmake_format" },
            lua = { "stylua" },
            ocaml = { "ocamlformat" },
            rust = { "rustfmt" },
            sh = { "shfmt" },
            ps1 = { lsp_format = "prefer" },
        },

        default_format_opts = {
            lsp_format = "fallback",
        },

        format_on_save = function(bufnr)
            if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                return
            end

            return {
                timeout_ms = 1000,
            }
        end,

        notify_on_error = true,
        notify_no_formatters = true,
    },
}
