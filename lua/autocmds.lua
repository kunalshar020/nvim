local group = vim.api.nvim_create_augroup('MyCommands',{clear = true})
vim.api.nvim_create_autocmd('TextYankPost', { -- Flash the yank
	group=group,
	callback = function()
		vim.hl.on_yank()
	end,
})

