return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "VeryLazy",
	priority = 1000,
	config = function()
		require("tiny-inline-diagnostic").setup({
			preset = "powerline",
			options = {
				show_source = {
					enabled = true, -- Enable showing source names
					if_many = true, -- Only show source if multiple sources exist for the same diagnostic
				},
				multilines = {
					enabled = true,
					always_show = true,
					severity = { vim.diagnostic.severity.ERROR },
				},
			},
		})

		vim.diagnostic.config({
			virtual_text = false,
			severity_sort = true,
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "● ",
					[vim.diagnostic.severity.WARN] = "● ",
					[vim.diagnostic.severity.INFO] = "● ",
					[vim.diagnostic.severity.HINT] = "● ",
				},
			},
		})
	end,
}
