require("gitsigns").setup({
	current_line_blame_opts = {
		delay = 100,
	},
})

vim.keymap.set("n", "<leader>g", vim.cmd.LazyGit)
vim.keymap.set("n", "<leader>gb", "<cmd>Gitsigns toggle_current_line_blame<CR>")
