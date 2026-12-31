local opt = vim.opt

opt.laststatus = 0

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.winborder = "rounded"
opt.textwidth = 88
opt.breakindent = true

-- Usability
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.splitright = true
opt.splitbelow = true

-- Scrolling
opt.scrolloff = 8

-- Autocomplete
opt.completeopt = "menuone,noinsert,popup"
