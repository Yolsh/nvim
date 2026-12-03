require("nvim-treesitter").setup({
    highlight = { enable = true },
    indent = { enable = true },
})

require("nvim-treesitter").install({
    "bash",
    "html",
    "latex",
    "lua",
    "markdown",
    "markdown_inline",
    "regex",
    "json",
    "yaml",
    "toml",
})

-- vim.api.nvim_create_autocmd("FileType", {
--     callback = function(args)
--         local lang = vim.treesitter.language.get_lang(args.match)
--         if not lang then
--             return
--         end
--         pcall(vim.treesitter.start, args.buf, lang)
--     end,
-- })
