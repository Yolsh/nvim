require("mini.sessions").setup({
	autoread = true,
	autowrite = true,
	file = ".session",
})

vim.keymap.set("n", "<leader>ss", function()
	require("mini.sessions").write(".session")
end)
