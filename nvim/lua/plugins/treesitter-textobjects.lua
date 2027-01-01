local function select(key, capture, desc)
    return {
        key,
        function()
            require("nvim-treesitter-textobjects.select")
                .select_textobject(capture, "textobjects")
        end,
        mode = { "x", "o" },
        desc = desc,
    }
end

return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        lookahead = true,
        selection_modes = {},
        include_surrounding_whtespace = false
    },

    keys = {
        -- Functions
        select("if", "@function.inner", "Inside function"),
        select("af", "@function.outer", "Around function"),

        -- Classes 
        select("ic", "@class.inner", "Inside class"),
        select("ac", "@class.outer", "Around class"),

        -- Parameters 
        select("ia", "@parameter.inner", "Inside parameter"),
        select("aa", "@parameter.outer", "Around parameter"),

        -- Loops 
        select("il", "@loop.inner", "Inside loop"),
        select("al", "@loop.outer", "Around loop"),

        -- Conditionals 
        select("ii", "@conditional.inner", "Inside conditional"),
        select("ai", "@conditional.outer", "Around conditional"),

        -- Calls 
        select("ik", "@call.inner", "Inside call"),
        select("ak", "@call.outer", "Around call"),
    }
}
