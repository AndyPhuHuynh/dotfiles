local map = vim.keymap.set

-- Window navigation
map("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Vertical split" })
map("n", "<leader>ws", "<cmd>split<CR>", { desc = "Horizontal split" })
map("n", "<leader>wc", "<cmd>close<CR>", { desc = "Close window" })
map("n", "<leader>we", "<C-w>=", { desc = "Equalize windows" })

-- Editing
map("x", "<", "<gv", { desc = "Indent left and reselect" })
map("x", ">", ">gv", { desc = "Indent right and reselect" })

-- Editor toggles
local function toggle_setting(name)
    return function()
        vim.opt[name] = not vim.opt[name]:get()
    end
end

map("n", "<leader>tn", toggle_setting("number"), { desc = "Toggle line numbers" })
map("n", "<leader>tr", toggle_setting("relativenumber"), { desc = "Toggle relative nine numbers" })
map("n", "<leader>tw", toggle_setting("wrap"), { desc = "Toggle line wrapping" })
