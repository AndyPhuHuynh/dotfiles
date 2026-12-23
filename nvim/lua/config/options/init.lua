local opt = vim.opt

-- Appearence
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.wrap = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = -1
opt.expandtab = true
opt.autoindent = true
opt.smarttab = true 

-- Searching
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Navigation
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.splitright = true
opt.splitbelow = true

-- Undo
opt.undofile = true
opt.undolevels = 9999

-- Responsiveness
opt.updatetime = 250
opt.timeoutlen = 500

-- Editing
opt.confirm = true

-- Shell
require("config.options.shell")
