return {
	{
		"jiaoshijie/undotree",
		dependencies = "nvim-lua/plenary.nvim",
		config = true,
		keys = { { "<leader>ut", "<cmd>lua require('undotree').toggle()<cr>" } },
	},

	{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, config = true },

	{ "windwp/nvim-autopairs", event = "InsertEnter", config = true },

	"jremmen/vim-ripgrep",
	"nimbus117/markdown.vim",
	"nimbus117/prettier.vim",
	"sindrets/diffview.nvim",
	"tommcdo/vim-exchange",
	"tpope/vim-eunuch",
	"tpope/vim-fugitive",
	"tpope/vim-repeat",
	"tpope/vim-surround",
	"tpope/vim-unimpaired",
}
