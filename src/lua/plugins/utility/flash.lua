local flash = require("flash")

flash.setup({
	modes = {
		search = {
			enabled = true,
		},
	},
})

vim.keymap.set({ "n", "x", "o" }, "<leader>f", function()
	flash.jump()
end)
