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

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if vim.fn.argc() == 1 then
			local path = vim.fn.argv()[1]

			if vim.fn.isdirectory(path) == 1 then
				require("mini.files").open(path)
			end
		end
	end,
})

require("mini.sessions").setup({
	autoread = true,
	autowrite = true,
	file = ".session",
})

require("remember")

vim.keymap.set("n", "<leader>ss", function()
	require("mini.sessions").write(".session")
end)

vim.keymap.set("n", "<leader>ft", function()
	if not require("mini.files").close() then
		require("mini.files").open()
	end
end)
