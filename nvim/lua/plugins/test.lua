return {
	"vim-test/vim-test",
	dependencies = { "preservim/vimux" },
	config = function()
		vim.cmd('let test#strategy="vimux"')
		vim.cmd('let g:VimuxOrientation = "h"')
		vim.cmd('let g:VimuxHeight = "50%"')
	end,
}
