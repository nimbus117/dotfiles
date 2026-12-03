local M = {}

-- close tab and go to previous
function M.closeTab()
	if vim.fn.tabpagenr() < vim.fn.tabpagenr("$") and vim.fn.tabpagenr() > 1 then
		vim.cmd("tabclose")
		vim.cmd("normal gT")
	elseif vim.fn.tabpagenr("$") > 1 then
		vim.cmd("tabclose")
	end
end

M.kmap = vim.keymap.set

-- default options for keymaps
function M.default_opts(opts)
	local defaults = { noremap = true, silent = true }
	for k, v in pairs(opts) do
		defaults[k] = v
	end
	return defaults
end

return M
