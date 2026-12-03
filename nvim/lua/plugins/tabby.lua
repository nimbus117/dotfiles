return {
	"nanozuki/tabby.nvim",
	config = function()
		local theme = {
			fill = "TabLineFill",
			line = "TabLine",
			current_tab = { fg = "#1e1e2e", bg = "#89b4fa", style = "bold" },
		}

		require("tabby.tabline").set(function(line)
			return {
				{
					{ "  ", hl = theme.line },
					line.sep(" ", theme.line, theme.fill),
				},
				line.tabs().foreach(function(tab)
					local hl = tab.is_current() and theme.current_tab or theme.line
					---@diagnostic disable-next-line: missing-return-value
					return {
						line.sep("", hl, theme.fill),
						tab.number(),
						tab.name(),
						line.sep(" ", hl, theme.fill),
						hl = hl,
						margin = " ",
					}
				end),
				line.spacer(),
				{
					line.sep(" ", theme.line, theme.fill),
					{ "  ", hl = theme.line },
				},
				hl = theme.fill,
			}
		end)
	end,
}
