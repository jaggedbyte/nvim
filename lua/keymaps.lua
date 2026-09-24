-- KEYMAPS --
local keymap = vim.keymap.set
local s = { silent = true }
local opts = { remap = false, silent = true }

vim.g.mapleader = " "

keymap("n", "<space>", "<Nop>")

keymap("i", "jk", "<esc>")

keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

keymap("n", "<C-s>", "<cmd>w!<CR>") -- save the current file foo
keymap("n", "<leader>q", "<cmd>q<CR>", s)

keymap("n", "<leader>e", ":Lexplore<cr>", s)

keymap("n", "<c-h>", ":wincmd h<cr>", s)
keymap("n", "<c-l>", ":wincmd l<cr>", s)
keymap("n", "<c-j>", ":wincmd j<cr>", s)
keymap("n", "<c-k>", ":wincmd k<cr>", s)

-- keymap("n", "<leader>ps", '<cmd>lua vim.pack.update()<CR>')

keymap({ "n", "v", "x" }, "<leader>y", '"+y<cr>')
keymap({ "n", "v", "x" }, "<leader>d", '"d<cr>')
-- keymap({ "n", "v", "x" }, "<leader>p", '"+p<cr>')
-- keymap({ "n", "v", "x" }, "<leader>P", '"+P<cr>')

local function toggle_quickfix()
	local qf_open = false
	for _, win in ipairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			qf_open = true
			break
		end
	end

	if qf_open then
		vim.cmd("cclose")
	else
		vim.diagnostic.setqflist()
		vim.cmd("copen")
	end
end

vim.keymap.set("n", "<leader>d", toggle_quickfix, { desc = "Toggle quickfix (diagnostic) list" })
vim.keymap.set("n", "<leader>ce", ":vsplit $MYVIMRC<cr>", s)
vim.keymap.set("n", "<leader>cs", ":source $MYVIMRC<cr>", s)

-- vim.keymap.set("n", '<leader>"', 'viw<esc>a"<esc>bi"<esc>lel')

vim.keymap.set("n", "<leader>lc", function()
	local file = vim.fn.expand("%")
	local pdf = vim.fn.expand("%:r") .. ".pdf"

	vim.fn.jobstart({ "pdflatex", "-interaction=nonstopmode", file }, {
		on_exit = function(_, code)
			if code == 0 then
				vim.fn.jobstart({ "zathura", pdf })
			else
				vim.notify("pdflatex compilation failed", vim.log.levels.ERROR)
			end
		end,
	})
end, { desc = "Compile LaTeX and open PDF" })

keymap("n", "<leader>tt", ":VimwikiToggleListItem<cr>", s)

vim.keymap.set("n", "<leader>ut", require("transparent").toggle, { desc = "Toggle background transparency" })

-- Alignment
vim.keymap.set("x", "ga", "<Plug>(EasyAlign)", { silent = true, remap = true })
vim.keymap.set("n", "ga", "<Plug>(EasyAlign)", { silent = true, remap = true })

vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Browse files from here" })
-- vim.keymap.set("n", "-", require("oil").toggle_float)
