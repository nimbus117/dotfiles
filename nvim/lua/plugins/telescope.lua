local keymap_utils = require("utils.keymaps")
local kmap = keymap_utils.kmap
local defaultOpts = keymap_utils.default_opts

return {
	"nvim-telescope/telescope.nvim",
	event = "VimEnter",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		{ "nvim-telescope/telescope-ui-select.nvim" },
		{ "nvim-tree/nvim-web-devicons" },
	},
	config = function()
		require("telescope").setup({
			extensions = {
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
			},
			defaults = {
				sorting_strategy = "ascending",
				layout_strategy = "vertical",
				layout_config = {
					prompt_position = "top",
					vertical = {
						mirror = true,
					},
				},
			},
		})

		pcall(require("telescope").load_extension, "fzf")
		pcall(require("telescope").load_extension, "ui-select")

		local builtin = require("telescope.builtin")
		local oldFiles = function()
			builtin.oldfiles({ only_cwd = true })
		end

		kmap("n", "<leader>sb", builtin.buffers, defaultOpts({ desc = "Search [B]uffers" }))
		kmap("n", "<leader>sd", builtin.diagnostics, defaultOpts({ desc = "[S]earch [D]iagnostics" }))
		kmap("n", "<leader>sf", builtin.find_files, defaultOpts({ desc = "[S]earch [F]iles" }))
		kmap("n", "<leader>sg", builtin.live_grep, defaultOpts({ desc = "[S]earch by [G]rep" }))
		kmap("n", "<leader>sh", builtin.help_tags, defaultOpts({ desc = "[S]earch [H]elp" }))
		kmap("n", "<leader>so", oldFiles, defaultOpts({ desc = "Search [O]ld Files" }))
		kmap("n", "<leader>sr", builtin.resume, defaultOpts({ desc = "[S]earch [R]esume" }))
		kmap("n", "<leader>sw", builtin.grep_string, defaultOpts({ desc = "[S]earch current [W]ord" }))
	end,
}
