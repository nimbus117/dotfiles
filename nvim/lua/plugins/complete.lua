return {
	"saghen/blink.cmp",
	dependencies = {
		"saghen/blink.lib",
		"rafamadriz/friendly-snippets",
	},
	build = function()
		---@diagnostic disable-next-line: undefined-field
		require("blink.cmp").build():pwait()
	end,
	opts = {
		completion = {
			list = { selection = { preselect = false, auto_insert = true } },
		},
		cmdline = { enabled = false },
	},
}
