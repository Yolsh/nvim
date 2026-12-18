vim.cmd("packadd nvim.undotree")

vim.keymap.set("n", "<leader>u", vim.cmd.Undotree)

vim.g.loaded_nvim_dir_plugin = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
