local map = vim.keymap.set

-- Buffers
map("n", "<leader>bn", "<cmd>bnext<CR>",     { desc = "Next buffer" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bb", "<cmd>buffer #<CR>",  { desc = "Alternate buffer" })
map("n", "<leader>bl", "<cmd>ls<CR>",        { desc = "List buffers" })
map("n", "<leader>bd", "<cmd>bdelete<CR>",   { desc = "Delete buffer" })

-- Windows
map("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Vertical split" })
map("n", "<leader>ws", "<cmd>split<CR>",  { desc = "Horizontal split" })
map("n", "<leader>wc", "<cmd>close<CR>",  { desc = "Close window" })
map("n", "<leader>wo", "<cmd>only<CR>",   { desc = "Close other windows" })
map("n", "<leader>w=", "<C-w>=",          { desc = "Equalize windows" })

-- Tabs
map("n", "<leader>tn", "<cmd>tabnew<CR>",   { desc = "New tab" })
map("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Close tab" })
map("n", "<leader>to", "<cmd>tabonly<CR>",  { desc = "Close other tabs" })

-- Editing
map("x", "<", "<gv", { desc = "Indent left and reselect" })
map("x", ">", ">gv", { desc = "Indent right and reselect" })

-- Editor toggles
local function toggle_setting(name)
    return function()
        vim.o[name] = not vim.o[name]
    end
end

map("n", "<leader>en", toggle_setting("number"),         { desc = "Toggle line numbers" })
map("n", "<leader>er", toggle_setting("relativenumber"), { desc = "Toggle relative nine numbers" })
map("n", "<leader>ew", toggle_setting("wrap"),           { desc = "Toggle line wrapping" })

-- Diagnostics
local function open_line_diagnostics()
    vim.diagnostic.open_float({
        scope = "line",
    })
end

local function open_quickfix_list()
    vim.diagnostic.setqflist()
end

local function open_location_list()
    vim.diagnostic.setloclist()
end

local function toggle_diagnostics()
    local filter = { bufnr = 0 }
    vim.diagnostic.enable(
        not vim.diagnostic.is_enabled(filter),
        filter
    )
end

map("n", "<leader>cd", open_line_diagnostics, { desc = "Line diagnostics" })
map("n", "<leader>cq", open_quickfix_list, { desc = "Diagnostic quickfix list" })
map("n", "<leader>cl", open_location_list, { desc = "Diagnostic location list" })
map("n", "<leader>ct", toggle_diagnostics, { desc = "Toggle diagnostics" })
