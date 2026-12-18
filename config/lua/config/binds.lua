vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+Y')

vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")

vim.keymap.set("n", "<C-q>", ":noh<CR>")

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local opts = {
			buffer = args.buf,
			silent = true,
		}

		vim.keymap.set("n", "<leader>lg", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "<leader>ld", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "<leader>ls", require("telescope.builtin").lsp_document_symbols)
	end,
})
