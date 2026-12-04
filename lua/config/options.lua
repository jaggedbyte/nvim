-- OPTIONS --
local set = vim.opt
local g = vim.g

g.netrw_liststyle = 3 -- tree view
g.netrw_banner = 0 -- hide the top banner
g.netrw_winsize = 25 -- fix the left split width
g.netrw_browse_split = 0 -- open files in the previous window
g.netrw_altfile = 1 -- keep the alternate file correct

g.loaded_python3_provider = 0

g.have_nerd_font = true
require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "cmd",
		cmd = {
			height = 0.5,
		},
		dialog = {
			height = 0.5,
		},
		msg = {
			height = 0.5,
			timeout = 4000,
		},
		pager = {
			height = 1,
		},
	},
})

vim.o.syntax = "enable"
set.number = true
set.relativenumber = true
set.cursorline = false
set.wrap = false
set.scrolloff = 10
set.sidescrolloff = 8
set.textwidth = 80
-- set.virtualedit = "all"
set.linebreak = true
set.tabstop = 4
set.shiftwidth = 4
set.expandtab = true
set.autoindent = true
set.smartindent = true
set.fillchars = { eob = " " }
set.softtabstop = 4
set.ignorecase = true
set.smartcase = true
set.hlsearch = false
set.incsearch = true
set.cmdheight = 0
set.termguicolors = true
set.winborder = "rounded"
-- set.colorcolumn = "80"
set.splitbelow = true
set.splitright = true
set.showmatch = false
set.signcolumn = "no"
set.matchtime = 2
set.laststatus = 2
set.completeopt = "menuone,noinsert,popup,noselect"
set.showmode = false
set.pumheight = 10
set.pumblend = 10
set.winblend = 0
set.conceallevel = 0
set.concealcursor = ""
set.lazyredraw = true
set.synmaxcol = 300
set.backup = false
set.numberwidth = 4
-- set.listchars = "tab: ,multispace:| "
set.showbreak = "󱞩"
set.listchars = "space:,tab:  ,multispace: ,eol:$"
set.inccommand = "split"
set.list = false
set.writebackup = false
set.swapfile = false

local undodir = vim.fn.expand("$XDG_CACHE_HOME/vim/undodir")
if
    vim.fn.isdirectory(undodir) == 0
then
    vim.fn.mkdir(undodir, "p")
end

set.undodir = undodir
set.updatetime = 300
set.timeoutlen = 500
set.ttimeoutlen = 0
set.autoread = true
set.autowrite = false
set.hidden = true
set.errorbells = false
set.backspace = "indent,eol,start"
set.autochdir = false
-- set.iskeyword:append("-")
set.path:append("**")
set.selection = "inclusive"
set.mouse = "a"
set.clipboard = "unnamedplus"
set.modifiable = true
set.encoding = "UTF-8"
set.guicursor = "i:block"

vim.cmd([[ set nocompatible ]])
