local flash = require("flash")

vim.keymap.set({ "n", "x", "o" }, "s", function()
	flash.jump()
end)
