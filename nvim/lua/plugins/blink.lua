return {
    "saghen/blink.cmp",

    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },

    dependencies = {
        "rafamadriz/friendly-snippets"
    },

    opts = {
        sources = {
            default = {
                "lsp",
                "path",
                "snippets",
                "buffer",
            },

            providers = {
                lsp = {
                    fallbacks = { "buffer" },
                },
            },
        },

        keymap = {
            preset = "default",
        },

        appearance = {
            nerd_font_variant = "mono"
        },

        completion = {
            documentation = {
                auto_show = true
            },
        },

        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
    },

    config = function(_, opts)
        local blink = require("blink.cmp")
        blink.setup(opts)

        vim.lsp.config("*", {
            capabilities = blink.get_lsp_capabilities()
        })
    end
}
