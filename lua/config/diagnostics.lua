local vt_config = {
	virt_text_pos = "right_align",
	current_line = false,
	prefix = function(diagnostic)
		local icons = {
			[vim.diagnostic.severity.ERROR] = "󰅚",
			[vim.diagnostic.severity.WARN] = "󰀪",
			[vim.diagnostic.severity.INFO] = "󰀪",
			[vim.diagnostic.severity.HINT] = "⚑",
		}
		return icons[diagnostic.severity] or ""
	end,
}

vim.diagnostic.config({
	virtual_text = vt_config,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚",
			[vim.diagnostic.severity.WARN] = "󰀪",
			[vim.diagnostic.severity.INFO] = "󰀪",
			[vim.diagnostic.severity.HINT] = "⚑",
		},
	},
	underline = true,
	update_in_insert = true,
})

vim.api.nvim_create_autocmd("InsertEnter", {
	callback = function()
		vim.diagnostic.config({ virtual_text = false })
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	callback = function()
		vim.diagnostic.config({ virtual_text = vt_config })
	end,
})
