local keymap_utils = require("utils.keymaps")
local kmap = keymap_utils.kmap
local default_opts = keymap_utils.default_opts
local closeTab = keymap_utils.closeTab

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- insert mode mappings
kmap("i", "jk", "<esc>", { desc = "Exit insert mode with jk" })

-- command mode mappings
kmap("c", "<c-n>", "<down>", { desc = "Scroll next commands with c_n" })
kmap("c", "<c-p>", "<up>", { desc = "Scroll previous commands with c_p" })

-- normal mode mappings
kmap(
	"n",
	"<leader>/",
	":setlocal hlsearch!<cr>:setlocal hlsearch?<cr>",
	default_opts({ desc = "Clear search highlights" })
)
kmap("n", "<leader><leader>", "<c-w>w", default_opts({ desc = "Go to next window" }))
kmap(
	"n",
	"<leader>e",
	"&ft == 'netrw' ? ':Rexplore<cr>' : ':Explore<cr>'",
	default_opts({ desc = "Toggle netrw", expr = true })
)
kmap("n", "<leader>gd", ":DiffviewOpen<cr>", default_opts({ desc = "Open git diff in new tab" }))
kmap("n", "<leader>gl", ":tab Git log %<cr>", default_opts({ desc = "Open git log of current file in new tab" }))
kmap("n", "<leader>gs", ":tab Git<cr>", default_opts({ desc = "Open git status in new tab" }))
kmap("n", "<leader>i", ":setlocal list!<cr>:setlocal list?<cr>", default_opts({ desc = "Toggle invisibles" }))
kmap("n", "<leader>l", ":setlocal wrap!<cr>:setlocal wrap?<cr>", default_opts({ desc = "Toggle line wrapping" }))
kmap(
	"n",
	"<leader>ms",
	':mksession! .vimsess<cr>:echo "Session saved"<cr>',
	default_opts({ desc = "Save the current session as .vimsess" })
)
kmap(
	"n",
	"<leader>n",
	":setlocal relativenumber!<cr>:setlocal relativenumber?<cr>",
	default_opts({ desc = "Toggle relative line numbers" })
)
kmap(
	"n",
	"<leader>rw",
	":%s/\\<<c-r><c-w>\\>\\C//g<left><left>",
	default_opts({ desc = "Find and replace word under cursor", silent = false })
)
kmap("n", "<leader>sp", ":setlocal spell!<cr>:setlocal spell?<cr>", default_opts({ desc = "Toggle spell checking" }))
kmap("n", "<leader>ss", ":source .vimsess<cr>", default_opts({ desc = "Source the session saved in .vimsess" }))
kmap("n", "<leader>tc", closeTab, default_opts({ desc = "Close current tab" }))
kmap("n", "<leader>tn", ":tabnew<cr>", default_opts({ desc = "Open new tab" }))
kmap("n", "<leader>to", ":tabonly<cr>", default_opts({ desc = "Close all other tabs" }))
kmap("n", "<leader>ut", ":lua require('undotree').toggle()<cr>", default_opts({ desc = "Toggle undotree" }))
kmap("n", "<leader>w", "<c-w>", default_opts({ desc = "Same as CTRL-w" }))
kmap("n", "<leader>we", "<c-w>v<c-w>T", default_opts({ desc = "Clone the current window in a new tab" }))
kmap("n", "<leader>wt", "<c-w>T", default_opts({ desc = "Move the current window to a new tab page" }))
kmap("n", "<leader>x", ":MdCheckboxToggle<cr>", default_opts({ desc = "Toggle markdown checkbox" }))
