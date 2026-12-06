vim.diagnostic.config({
	signs = {
		virtual_text = {
			virt_text_pos = "right_align",
			prefix = function(diagnostic)
				local icons = {
					[vim.diagnostic.severity.ERROR] = "󰅚",
					[vim.diagnostic.severity.WARN] = "󰀪",
					[vim.diagnostic.severity.INFO] = "󰀪",
					[vim.diagnostic.severity.HINT] = "⚑",
				}
				return icons[diagnostic.severity] or ""
			end,
		},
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

local virtual_text = vim.diagnostic.handlers.virtual_text

vim.diagnostic.handlers.virtual_text = {
	show = function(namespace, bufnr, diagnostics, opts)
		vim.print("HELLO")
		local mode = vim.api.nvim_get_mode()

		if mode == "n" then
			local cursor_line = vim.api.nvim_win_get_cursor(0)[1] - 1

			diagnostics = vim.tbl_filter(function(diagnostic)
				return diagnostic.lnum ~= cursor_line
			end, diagnostics)
		end
		virtual_text.show(namespace, bufnr, diagnostics, opts)
	end,

	hide = virtual_text.hide,
}

vim.api.nvim_create_autocmd("BufWritePost", {
	callback = function()
		local ft = vim.bo.filetype
		if lint.linters_by_ft[ft] then
			lint.try_lint()
		end
	end,
})
