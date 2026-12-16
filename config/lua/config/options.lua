vim.g.mapleader = " "

vim.o.exrc = true

vim.g.loaded_nvim_dir_plugin = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = false
vim.o.autoindent = true

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"

vim.o.wrap = true
vim.o.incsearch = true

vim.o.scrolloff = 8
vim.o.updatetime = 50

vim.g.clipboard = "wl-copy"

vim.o.undofile = true
vim.o.undodir = os.getenv("HOME") .. "/.nvim/undo"
vim.o.swapfile = false
vim.o.backup = false

vim.o.winborder = "rounded"

vim.o.cmdheight = 0
