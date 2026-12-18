vim.keymap.set("n", "<leader>ft", function()
	if not require("mini.files").close() then
		require("mini.files").open()
	end
end)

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
