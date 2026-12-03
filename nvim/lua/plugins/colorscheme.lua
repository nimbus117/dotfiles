return {
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			custom_highlights = function(colors)
				return {
					Folded = { bg = colors.none },
				}
			end,
		})
		vim.o.background = "dark"
		vim.cmd.colorscheme("catppuccin")
	end,
}
