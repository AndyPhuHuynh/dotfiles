local function has_textobject(capture)
    local ok, parser = pcall(vim.treesitter.get_parser, 0)
    if not ok or not parser then
        return
    end

    local query = vim.treesitter.query.get(parser:lang(), "textobjects")
    if not query then
        return
    end

    return vim.tbl_contains(query.captures, capture:sub(2))
end

local function select(key, capture, desc)
    return {
        key,
        function()
            if not has_textobject(capture) then
                return
            end
            require("nvim-treesitter-textobjects.select").select_textobject(capture, "textobjects")
        end,
        mode = { "x", "o" },
        desc = desc,
    }
end

local function move(key, method, capture, desc)
    return {
        key,
        function()
            if not has_textobject(capture) then
                return
            end
            require("nvim-treesitter-textobjects.move")[method](capture, "textobjects")
        end,
        mode = { "n", "x", "o" },
        desc = desc,
    }
end

local function repeat_move(key, method, desc, expr)
    return {
        key,
        function()
            return require("nvim-treesitter-textobjects.repeatable_move")[method]()
        end,
        mode = { "n", "x", "o" },
        desc = desc,
        expr = expr or false,
    }
end

local function swap(key, method, capture, desc)
    return {
        key,
        function()
            if not has_textobject(capture) then
                return
            end
            require("nvim-treesitter-textobjects.swap")[method](capture)
        end,
        desc = desc,
    }
end

return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    lazy = false,
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        select = {
            lookahead = true,
            selection_modes = {},
            include_surrounding_whitespace = false,
        },
        move = {
            set_jumps = true,
        },
    },

    keys = {
        -- Selection: functions
        select("im", "@function.inner", "Inside function"),
        select("am", "@function.outer", "Around function"),

        -- Selection: classes
        select("ic", "@class.inner", "Inside class"),
        select("ac", "@class.outer", "Around class"),

        -- Selection: parameters
        select("ia", "@parameter.inner", "Inside parameter"),
        select("aa", "@parameter.outer", "Around parameter"),

        -- Selection: loops
        select("il", "@loop.inner", "Inside loop"),
        select("al", "@loop.outer", "Around loop"),

        -- Selection: conditionals
        select("ii", "@conditional.inner", "Inside conditional"),
        select("ai", "@conditional.outer", "Around conditional"),

        -- Selection: calls
        select("ik", "@call.inner", "Inside call"),
        select("ak", "@call.outer", "Around call"),

        -- Movement: function
        move("]m", "goto_next_start", "@function.outer", "Next function start"),
        move("[m", "goto_previous_start", "@function.outer", "Previous function start"),
        move("]M", "goto_next_end", "@function.outer", "Next function end"),
        move("[M", "goto_previous_end", "@function.outer", "Previous function end"),

        -- Movement: class
        move("]c", "goto_next_start", "@class.outer", "Next class start"),
        move("[c", "goto_previous_start", "@class.outer", "Previous class start"),
        move("]C", "goto_next_end", "@class.outer", "Next class end"),
        move("[C", "goto_previous_end", "@class.outer", "Previous class end"),

        -- Movement: parameter
        move("]a", "goto_next_start", "@parameter.inner", "Next parameter"),
        move("[a", "goto_previous_start", "@parameter.inner", "Previous parameter"),

        -- Movement: call
        move("]k", "goto_next_start", "@call.outer", "Next call"),
        move("[k", "goto_previous_start", "@call.outer", "Previous call"),

        -- Repeatable movements
        repeat_move(";", "repeat_last_move_next", "Repeat last move next"),
        repeat_move(",", "repeat_last_move_previous", "Reverse last move previous"),

        -- Native character-search integration
        repeat_move("f", "builtin_f_expr", "Find forward", true),
        repeat_move("F", "builtin_F_expr", "Find backward", true),
        repeat_move("t", "builtin_t_expr", "Till forward", true),
        repeat_move("T", "builtin_T_expr", "Till backward", true),

        -- Swapping: function
        swap("<leader>xm", "swap_next", "@function.outer", "Swap function with next"),
        swap("<leader>xM", "swap_previous", "@function.outer", "Swap function with previous"),

        -- Swapping: class
        swap("<leader>xc", "swap_next", "@class.outer", "Swap class with next"),
        swap("<leader>xC", "swap_previous", "@class.outer", "Swap class with previous"),

        -- Swapping: parameter
        swap("<leader>xa", "swap_next", "@parameter.inner", "Swap parameter with next"),
        swap("<leader>xA", "swap_previous", "@parameter.inner", "Swap parameter with previous"),
    },
}
