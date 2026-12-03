local set = vim.opt

set.diffopt = set.diffopt + "vertical"
set.foldenable = false
set.foldmethod = "expr"
set.foldexpr = "v:lua.vim.treesitter.foldexpr()"
set.laststatus = 2
set.linebreak = true
set.listchars = { space = "·", tab = "» ", eol = "¬", nbsp = "␣" }
set.mouse = ""
set.ruler = false
set.scrolloff = 2
set.shortmess = set.shortmess + "I"
set.showmode = false
set.spelllang = "en_gb"
set.splitbelow = true
set.splitright = true
set.startofline = true
set.synmaxcol = 500
set.undofile = true
set.wildignorecase = true
set.wrap = false

set.number = true
set.numberwidth = 4
set.relativenumber = true
set.signcolumn = "number"

set.expandtab = true
set.shiftwidth = 2
set.softtabstop = 2
set.tabstop = 2

vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_list_hide = ".swp$"

vim.o.pumheight = 10
vim.o.updatetime = 250
