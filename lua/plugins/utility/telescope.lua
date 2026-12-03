require("telescope").setup({
	defaults = {
		layout_config = {
			horizontal = {
				height = 0.8,
				preview_cutoff = 120,
				preview_width = 0.55,
				prompt_position = "top",
				width = 0.8
			},
		},
		layout_strategy = "horizontal",
	},
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
