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

vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
    group = vim.api.nvim_create_augroup(
        "UserTreesitterFold",
        { clear = true }
    ),
    callback = function(event)
        local filetype = vim.bo[event.buf].filetype
        local lang = vim.treesitter.language.get_lang(filetype)

        local has_folds = lang
            and vim.treesitter.language.add(lang)
            and vim.treesitter.query.get(lang, "folds") ~= nil

        for win in vim.iter(vim.fn.win_findbuf(event.buf)) do
            if has_folds then
                vim.wo[win][0].foldmethod = "expr"
                vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            else
                vim.wo[win][0].foldmethod = "manual"
                vim.wo[win][0].foldexpr = "0"
            end
        end
    end,
})
