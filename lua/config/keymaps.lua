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

keymap("n", "<leader>tc", "<cmd>tabnew<CR>", s)
keymap("n", "<leader>tp", "<cmd>tabprev<CR>", s)
keymap("n", "<leader>tn", "<cmd>tabnext<CR>", s)
keymap("n", "<leader>td", "<cmd>tabclose<CR>", s)
-- keymap("n", "<tab>", "<cmd>tabnext<CR>", s)
-- keymap("n", "<s-tab>", "<cmd>tabprev<CR>", s)

-- keymap("n", "<leader>e", ":Lexplore<cr>", s)

keymap("n", "<c-h>", ":wincmd h<cr>", s)
keymap("n", "<c-l>", ":wincmd l<cr>", s)
keymap("n", "<c-j>", ":wincmd j<cr>", s)
keymap("n", "<c-k>", ":wincmd k<cr>", s)

keymap("n", "<c-u>", "<c-u>zz")
keymap("n", "<c-d>", "<c-d>zz")

keymap("n", "<leader>ps", "<cmd>lua vim.pack.update()<CR>")

keymap("v", ">", ">gv")
keymap("v", "<", "<gv")

keymap({ "n", "v" }, "<leader>y", '"+y')
keymap("n", "<leader>Y", '"+Y')
keymap({ "n", "v" }, "<leader>D", '"_d') -- delete without clobbering registers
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

	local function run_pdflatex(on_done)
		vim.fn.jobstart({
			"pdflatex",
			"-interaction=nonstopmode",
			file,
		}, {
			on_exit = function(_, code)
				on_done(code)
			end,
		})
	end

    vim.cmd("silent !write")
	run_pdflatex(function(code1)
		if code1 ~= 0 then
			vim.notify("pdflatex compilation failed (pass 1)", vim.log.levels.ERROR)
			return
		end

		run_pdflatex(function(code2)
			if code2 == 0 then
				vim.notify("LaTeX compiled successfully (2 passes)")
			else
				vim.notify("pdflatex compilation failed (pass 2)", vim.log.levels.ERROR)
			end
		end)
	end)
end, { desc = "Compile LaTeX (2 passes)" })

vim.keymap.set("n", "<leader>lo", function()
	local pdf = vim.fn.expand("%:r") .. ".pdf"

	vim.fn.jobstart({ "zathura", pdf })
end, { desc = "Open LaTeX PDF" })

-- keymap("n", "<leader>tt", ":VimwikiToggleListItem<cr>", s)

-- vim.keymap.set("n", "<leader>ut", require("transparent").toggle, { desc = "Toggle background transparency" })

-- Alignment
-- vim.keymap.set("x", "ga", "<Plug>(EasyAlign)", { silent = true, remap = true })
-- vim.keymap.set("n", "ga", "<Plug>(EasyAlign)", { silent = true, remap = true })

vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Browse files from here" })
-- vim.keymap.set("n", "-", require("oil").toggle_float)

local job_id = 0
vim.keymap.set("n", "<leader>st", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 10)

	---@diagnostic disable-next-line: unused-local
	job_id = vim.bo.channel
end, { desc = "Small terminal" })

vim.keymap.set("n", "<leader>df", "<cmd>Format<cr>", { desc = "Format the current document" })
