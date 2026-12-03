-- tree-sitter CLI must be installed system-wide
return {
	"romus204/tree-sitter-manager.nvim",
	config = function()
		require("tree-sitter-manager").setup({
			auto_install = true,
		})
	end,
}
