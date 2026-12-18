require("blink.cmp").setup({
	fuzzy = { implementation = "rust" },
	appearance = { use_nvim_cmp_as_default = true },
	keymap = {
		preset = "none",

		["<C-n>"] = { "select_next", "snippet_forward", "fallback" },
		["<C-p>"] = { "select_prev", "snippet_backward", "fallback" },
		["<C-w>"] = { "show", "hide" },
		["<C-l>"] = { "accept", "fallback" },
	},
	completion = {
		trigger = {
			show_on_insert = true,
			show_on_trigger_character = true,
			show_on_keyword = true,
			show_on_backspace = true,
		},

		menu = {
			auto_show = false,
			border = "rounded",
		},
		ghost_text = {
			enabled = true,
			show_with_menu = true,
		},
	},
	sources = {
		default = {
			"lsp",
			"snippets",
			"buffer",
			"path",
		},
	},
})
