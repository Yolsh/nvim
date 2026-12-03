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

local function reverse_navic() -- this doesnt work correctly
	if not navic.is_available() then
		return ""
	end
	local data = navic.get_data()
	local reversed = {}
	for i = #data, math.max(1, #data - 4), -1 do
		table.insert(reversed, data[i])
	end
	local breadcrumbs = navic.format_data(reversed)
	return #data > 5 and breadcrumbs .. "  .." or breadcrumbs
end

local custom_gruvbox = require("lualine.themes.gruvbox")

for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "inactive" }) do
	if custom_gruvbox[mode] and custom_gruvbox[mode].c then
		custom_gruvbox[mode].c.bg = "#3c3836"
	end
end

local lualine = require("lualine")

lualine.setup({
	options = {
		icons_enabled = true,
		theme = custom_gruvbox,
		globalstatus = true,
		section_separators = {
			left = "",
			right = "",
		},
		component_separators = {
			left = "",
			right = "",
		},
	},
	tabline = {
		lualine_a = {
			"mode",
			"location",
		},
		lualine_b = {
			"lsp_status",
			{ "diagnostics", color = { bg = "#504945" } },
		},
		lualine_c = {
			-- macro record show function
		},
		lualine_x = {},
		lualine_y = {
			"filetype",
			"filename",
		},
		lualine_z = {
			"branch",
			{
				"diff",
				colored = false,
			},
		},
	},
	sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = {},
		lualine_x = { reverse_navic },
		lualine_y = {},
		lualine_z = {},
	},
})

vim.g.tpipeline_statusline = "%!v:lua.require'lualine'.tabline()"
vim.g.tpipeline_restore = 1
vim.opt.showtabline = 0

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
