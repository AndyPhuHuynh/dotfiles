local severity = vim.diagnostic.severity

vim.diagnostic.config({
    virtual_text = {
        spacing = 4,
        prefix = "●",
        source = "if_many",
    },

    virtual_lines = false,

    signs = {
        text = {
            [severity.ERROR] = "󰅚",
            [severity.WARN]  = "󰀪",
            [severity.INFO]  = "󰋽",
            [severity.HINT]  = "󰌶",
        },
    },

    underline = true,
    update_in_insert = false,
    severity_sort = true,

    float = {
        border = "rounded",
        source = true,
        severity_sort = true
    }
})
