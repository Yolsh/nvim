require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		nix = { "alejandra" },
	},
	format_on_save = {
		lsp_format = "fallback",
	},
})

local lint = require("lint")

vim.diagnostic.config({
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

vim.api.nvim_create_autocmd("BufWritePost", {
	callback = function()
		local ft = vim.bo.filetype
		if lint.linters_by_ft[ft] then
			lint.try_lint()
		end
	end,
})
