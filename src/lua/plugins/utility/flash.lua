local flash = require("flash")

flash.setup({
	modes = {
		char = {
			enabled = false,
		},
	},
})

vim.keymap.set({ "n", "x", "o" }, "<leader>s", function()
	flash.jump()
end)
