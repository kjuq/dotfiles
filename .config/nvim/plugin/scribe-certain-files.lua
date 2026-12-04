if not os.getenv('KJUQ_DOCS') or not os.getenv('XDG_CONFIG_HOME') then
	return
end

local doc = os.getenv('KJUQ_DOCS')

local function source()
	local path = vim.fs.joinpath(doc, '.nvim.lua')
	if vim.fn.filereadable(path) == 0 then
		return
	end
	vim.cmd.source(path)
end

local function cd()
	vim.fn.chdir(doc)
end

vim.api.nvim_create_user_command('EditDashboard', function()
	cd()
	source()
	vim.cmd.edit(doc)
end, { desc = 'Edit Dashboard' })

vim.api.nvim_create_user_command('EditDailynote', function()
	cd()
	source()
	vim.cmd.edit(vim.fs.joinpath(doc, os.date('%Y-%m-%d.md')))
end, { desc = 'Edit daily note' })

vim.keymap.set('n', '<Space>st', '<CMD>EditDashboard<CR>', { desc = 'Edit Dashboard' })
vim.keymap.set('n', '<Space>sd', '<CMD>EditDailynote<CR>', { desc = 'Edit daily note' })
