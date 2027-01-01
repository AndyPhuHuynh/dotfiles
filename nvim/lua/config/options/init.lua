-- Appearence
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true
vim.opt.wrap = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smarttab = true

-- Searching
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Navigation
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Undo
vim.opt.undofile = true
vim.opt.undolevels = 9999

-- Responsiveness
vim.opt.updatetime = 250
vim.opt.timeoutlen = 500

-- Editing
vim.opt.confirm = true

-- Shell
require("config.options.shell")

-- Completion
vim.opt.completeopt = {
    "menu",
    "menuone",
    "noselect",
    "popup",
}

-- Folding
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldcolumn = "0"
