return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
        formatters_by_ft = {},

        default_format_opts = {
            lsp_format = "fallback",
        },

        notify_on_error = true,
        notify_no_formatters = true,
    },
}
