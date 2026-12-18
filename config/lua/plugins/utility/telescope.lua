local telescope = require("telescope")

telescope.setup({
	defaults = {
		sorting_strategy = "ascending",
		layout_config = {
			horizontal = {
				height = 0.8,
				preview_cutoff = 120,
				preview_width = 0.55,
				prompt_position = "top",
				width = 0.8,
			},
		},
		layout_strategy = "horizontal",
	},

	extensions = {
		["ui-select"] = {
			require("telescope.themes").get_dropdown(),
		},
	},
})

telescope.load_extension("ui-select")

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
vim.keymap.set("n", "<leader>fm", builtin.marks)
