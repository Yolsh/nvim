vim.api.nvim_create_autocmd("CursorHold", {
	callback = function()
		vim.diagnostic.open_float(nil, {
			focus = false,
			scope = "cursor",
			border = "rounded",
			source = "if_many",
		})
	end,
})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if os.execute("git rev-parse --is-inside-work-tree > /dev/null 2>&1") ~= 0 then
			return
		end

		vim.fn.jobstart("git fetch", {
			on_exit = function()
				local commits = vim.fn.system("git rev-list --count HEAD..@{u} 2>/dev/null"):gsub("%s+", "")
				if commits ~= "" and tonumber(commits) then
					vim.schedule(function()
						vim.notify(
							"󰊢 " .. commits .. " new commit(s), available on remote",
							vim.log.levels.INFO,
							{ title = "Git Status", icon = "󰊢" }
						)
					end)
				end
			end,
		})
	end,
})
