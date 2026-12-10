vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		-- FormatDisable! will disable formatting just for this buffer
		vim.b.disable_autoformat = true
		print("Formatting disabled for buffer " .. vim.api.nvim_buf_get_name(0))
	else
		vim.g.disable_autoformat = true
		print("Formatting disabled")
	end
end, {
	desc = "Disable autoformat-on-save (! for buffer only)",
	bang = true,
})

vim.api.nvim_create_user_command("FormatEnable", function(args)
	vim.b.disable_autoformat = false
	if not args.bang then
		-- FormatEnable! will enable formatting just for this buffer
		vim.g.disable_autoformat = false
		print("Formatting enabled")
	else
		print("Formatting disabled for buffer " .. vim.api.nvim_buf_get_name(0))
	end
end, {
	desc = "Enable autoformat-on-save (! for buffer only)",
	bang = true,
})

vim.api.nvim_create_user_command("FormatToggle", function(args)
	if args.bang then
		vim.b.disable_autoformat = not vim.b.disable_autoformat
		if vim.g.disable_autoformat then
			vim.g.disable_autoformat = false
		end
		print(
			"Formatting "
				.. (vim.b.disable_autoformat and "disabled" or "enabled")
				.. " for buffer "
				.. vim.api.nvim_buf_get_name(0)
		)
	else
		vim.g.disable_autoformat = not vim.g.disable_autoformat
		if vim.b.disable_autoformat then
			vim.b.disable_autoformat = false
		end
		print("Formatting " .. (vim.g.disable_autoformat and "disabled" or "enabled"))
	end
end, {
	desc = "Toggle autoformat-on-save (! for buffer only)",
	bang = true,
})
