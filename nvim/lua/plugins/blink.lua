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
            list = {
                selection = {
                    preselect = false,
                    auto_insert = false,
                },
            },
            trigger = {
                show_on_keyword = true,
                show_on_trigger_character = true,
                show_in_snippet = true,
                accept_on_trigger_character = false,
            },
            documentation = {
                auto_show = true,
            },
            ghost_text = {
                enabled = true,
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
