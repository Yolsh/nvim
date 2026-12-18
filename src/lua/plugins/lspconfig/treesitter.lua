require("nvim-treesitter").setup({
	highlight = { enable = true },
	indent = { enable = true },
})

require("nvim-treesitter").install({
	"bash",
	"html",
	"latex",
	"lua",
	"markdown",
	"markdown_inline",
	"regex",
	"json",
	"yaml",
	"toml",
})
