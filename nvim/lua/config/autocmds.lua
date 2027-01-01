local group = vim.api.nvim_create_augroup("ConfigAutocmds", {
    clear = true
})

vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    desc = "Highlight yanked text",
    callback = function()
        vim.hl.hl_op({
            higroup = "IncSearch",
            timeout = 200,
        })
    end
})

vim.api.nvim_create_autocmd("BufReadPost", {
    group = group,
    desc = "Restore last cursor position",
    callback = function(event)
        local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
        local line_count = vim.api.nvim_buf_line_count(event.buf)

        if mark[1] > 0 and mark[1] <= line_count then
            vim.api.nvim_win_set_cursor(0, mark)
        end
    end
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup(
        "UserTreesitterHighlight",
        { clear = true }
    ),
    callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)
        if not lang then return end

        if vim.treesitter.language.add(lang) then
            vim.treesitter.start(event.buf, lang)
        end
    end,
})
