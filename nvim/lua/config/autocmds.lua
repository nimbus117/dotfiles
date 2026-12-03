local miscGroup = vim.api.nvim_create_augroup("Misc", {
	clear = true,
})

vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
	desc = "Return the cursor to where it was the last time the file was closed",
	group = miscGroup,
	pattern = "*",
	command = 'silent! normal! g`"zv',
})

vim.api.nvim_create_autocmd({ "BufReadPre", "FileReadPre" }, {
	desc = "Enbale folds using the marker method in certain files",
	group = miscGroup,
	pattern = { "zshrc", "vimrc", "tmux.conf", "screenrc" },
	command = "setlocal foldmethod=marker",
})

vim.api.nvim_create_autocmd({ "FileType" }, {
	desc = "Don't insert comment leader when pressing o or O in normal mode",
	group = miscGroup,
	pattern = "*",
	command = "set formatoptions-=o",
})

vim.api.nvim_create_autocmd({ "FileType" }, {
	desc = "Enable spell checking on certain file types",
	group = miscGroup,
	pattern = { "markdown", "gitcommit" },
	command = "setlocal spell",
})

vim.api.nvim_create_autocmd({ "BufWinEnter", "InsertLeave", "VimEnter", "WinEnter" }, {
	desc = "Handle enabling cursorline",
	group = miscGroup,
	pattern = "*",
	command = "setlocal cursorline",
})

vim.api.nvim_create_autocmd({ "InsertEnter", "WinLeave" }, {
	desc = "Handle disabling cursorline",
	group = miscGroup,
	pattern = "*",
	command = "setlocal nocursorline",
})
