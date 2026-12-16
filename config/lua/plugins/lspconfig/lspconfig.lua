require("lspconfig")

local lowerHostname = string.lower(vim.uv.os_gethostname())

vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
	settings = {
		nixd = {
			nixpkgs = {
				expr = "import <nixpkgs> { }",
			},
			formatting = {
				command = { "alejandra" },
			},
			options = {
				nixos = {
					expr = '(builtins.getFlake "~/.nixconf").nixosConfigurations.' .. lowerHostname .. ".options",
				},
			},
		},
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			completion = {
				callSnippet = "Replace",
			},
			runtime = {
				version = "LuaJIT",
			},
		},
	},
})

vim.lsp.enable({
	"lua_ls",
	"nixd",
})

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

vim.api.nvim_create_autocmd("FileType", {
	pattern = "lua",
	callback = function()
		require("lazydev").setup()
		require("blink.cmp").setup({
			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},
		})
	end,
})
