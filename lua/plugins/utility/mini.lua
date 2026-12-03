require("mini.pairs").setup()

require("mini.comment").setup()

require("mini.ai").setup()

require("mini.surround").setup({
	mappings = {
		add = "sa", -- Add surrounding in Normal and Visual modes
		delete = "sd", -- Delete surrounding
		find = "sf", -- Find surrounding (to the right)
		find_left = "sF", -- Find surrounding (to the left)
		highlight = "sh", -- Highlight surrounding
		replace = "sr", -- Replace surrounding
	},
})

require("mini.sessions").setup({
	autoread = true,
	autowrite = true,
	file = ".session",
})

require("remember").setup()

vim.keymap.set("n", "<leader>ss", function()
	require("mini.sessions").write(".session")
end)

vim.keymap.set("n", "<leader>ft", function()
	if not require("mini.files").close() then
		require("mini.files").open()
	end
end)
