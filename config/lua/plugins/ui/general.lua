require("render-markdown").setup()

require("gruvbox").setup({
	overrides = {
		DiagnosticVirtualTextError = { fg = "#fb4934", bg = "#3c1f1e" },
		DiagnosticVirtualTextWarn = { fg = "#fabd2f", bg = "#3c301e" },
		DiagnosticVirtualTextInfo = { fg = "#83a598", bg = "#202e2b" },
		DiagnosticVirtualTextHint = { fg = "#8ec07c", bg = "#263326" },
	},
})

vim.cmd.colorscheme("gruvbox")
