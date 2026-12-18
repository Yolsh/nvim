local navic = require("nvim-navic")

-- move to bottom right at some point
navic.setup({
	highlight = true,
	depth_limit = 5,
	click = false,
	separator = "  ",
	depth_limit_indicator = "..",
	lsp = {
		auto_attach = true,
	},
})
