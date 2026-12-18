local lualine = require("lualine")
local custom_gruvbox = require("lualine.themes.gruvbox")
local navic = require("nvim-navic")

local function reverse_navic()
	if not navic.is_available() then
		return ""
	end
	local data = navic.get_data()
	local reversed = {}
	for i = #data, math.max(1, #data - 4), -1 do
		if data then
			table.insert(reversed, data[i])
		end
	end
	local breadcrumbs = navic.format_data(reversed)
	return #data > 5 and breadcrumbs .. "  .." or breadcrumbs
end

for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "inactive" }) do
	if custom_gruvbox[mode] and custom_gruvbox[mode].c then
		custom_gruvbox[mode].c.bg = "#3c3836"
	end
end

local keys = {}

vim.on_key(function(key)
	if vim.fn.reg_recording() ~= "" then
		table.insert(keys, vim.fn.keytrans(key))
	end
end)

local function macro_recording()
	local reg = vim.fn.reg_recording()
	if reg == "" then
		keys = {}
		return ""
	end

	local start = math.max(1, #keys - 14)
	local last_keys = {}

	for i = start, #keys do
		table.insert(last_keys, keys[i])
	end

	return "REC @" .. reg .. ": " .. (#keys > 15 and "󰍻 " or "") .. table.concat(last_keys)
end

lualine.setup({
	options = {
		icons_enabled = true,
		theme = custom_gruvbox,
		globalstatus = true,
		always_show_tabline = false,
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
		lualine_c = {},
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
		lualine_c = { macro_recording },
		lualine_x = { reverse_navic },
		lualine_y = {},
		lualine_z = {},
	},
})
