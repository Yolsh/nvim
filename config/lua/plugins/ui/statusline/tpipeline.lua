vim.g.tpipeline_statusline = "%!v:lua.require'lualine'.tabline()"
vim.g.tpipeline_restore = 1

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function()
		vim.opt.laststatus = 3
	end,
})

vim.api.nvim_create_autocmd("BufEnter", {
	callback = function(args)
		local clients = vim.lsp.get_clients({ bufnr = args.buf })
		vim.opt.laststatus = #clients > 0 and 3 or 0
	end,
})
