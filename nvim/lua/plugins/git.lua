local platform = require("config.platform")

local function open_lazygit()
    if not platform.lazygit_exists then
        vim.notify("LazyGit is not installed", vim.log.levels.WARNING)
        return
    end
    Snacks.lazygit()
end

return {
    {
        "folke/snacks.nvim",
        opts = {
            lazygit = { 
                enabled = true,
                configure = true,
            },
        },
        keys = {
            {
                "<leader>gg",
                open_lazygit,
                desc = "Open LazyGit",
            }
        }
    },
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            signs = {
                add          = { text = "│" },
                change       = { text = "│" },
                delete       = { text = "_" },
                topdelete    = { text = "‾" },
                changedelete = { text = "~" },
                untracked    = { text = "┆" },
            },
            signcolumn = true,

            numhl = false,
            linehl = false,
            word_diff = false,

            current_line_blame = false,
            current_line_blame_opts = {
                virt_text = true,
                virt_text_pos = "eol",
                delay = 500,
            },

            preview_config = {
                border = "rounded",
                style = "minimal",
                relative = "cursor",
                row = 0,
                col = 1,
            },

            attach_to_untracked = true,

            on_attach = function(bufnr)
                local gs = require("gitsigns")

                local function map(key, action, desc)
                    vim.keymap.set("n", key, action, {
                        buffer = bufnr,
                        desc = desc,
                    })
                end

                map("]h", function() gs.nav_hunk("next") end, "Next hunk")
                map("[h", function() gs.nav_hunk("prev") end, "Previous hunk")

                map("<leader>gs", gs.stage_hunk, "Stage hunk")
                map("<leader>gr", gs.reset_hunk, "Reset hunk")
                map("<leader>gp", gs.preview_hunk, "Preview hunk")
                map("<leader>gb", gs.blame_line, "Blame line")
                map("<leader>gd", gs.diffthis, "Git diff")
                map("<leader>gt", gs.toggle_current_line_blame, "Toggle blame")
            end
        }
    }
}
