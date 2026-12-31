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
            ["<C-k>"] = {
                "show_signature",
                "hide_signature",
                "fallback_to_mappings",
            },
        },

        appearance = {
            nerd_font_variant = "mono",
        },

        signature = {
            enabled = true,
            trigger = {
                enabled = false,
            },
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
}
