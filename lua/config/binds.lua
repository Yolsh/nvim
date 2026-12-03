vim.keymap.set("n", "<leader>ft", vim.cmd.Ex)
vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function (args)
		local opts = {
			buffer = args.buf,
			silent = true,
		}

		vim.keymap.set("n", "<leader>lg", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "<leader>ld", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, opts)
	end
})
