return {
    "saghen/blink.cmp",

    version = "1.*",

    event = { "InsertEnter", "CmdlineEnter" },

    opts = {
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
    }
}
