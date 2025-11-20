-- all neovim/vim options go here
if vim.g.neovide then
    vim.o.guifont = "Hack Nerd Font:h12.5"
end

vim.o.clipboard = "unnamedplus"

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.errorbells = false
vim.o.swapfile = false

vim.o.syntax = "on"
vim.o.mouse = "a"
vim.o.showcmd = true
vim.o.autoread = true
vim.o.autowrite = true
vim.o.cursorline = true
vim.o.nu = true
vim.o.relativenumber = true

vim.o.showmatch = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.incsearch = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.shiftround = true
vim.o.expandtab = false

vim.o.encoding = "utf-8"
vim.opt.listchars = { space = "⋅", tab = "→ " }
vim.opt.list = true

vim.o.background = "light"

vim.bo.autoindent = true
vim.bo.smartindent = true

-- TODO: see if any of these are needed/valid
vim.cmd 'colorscheme modus_operandi'
vim.o.termguicolors = true
vim.g.nvim_tree_respect_buf_cwd = 1

-- which-key required options
--vim.o.timeout = true
--vim.o.timeoutlen = 300
