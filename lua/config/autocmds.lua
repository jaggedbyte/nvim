-- AUTOCOMMANDS --
local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight yanked text
local highlight_group = augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ timeout = 170 })
	end,
	group = highlight_group,
})

autocmd("BufEnter", { command = [[set formatoptions-=cro]] })

-- Source :: https://github.com/smnatale/nvim_native/blob/main/lua/netrw.lua
-- netrw's built-in `%` opens new files in the netrw window instead of
-- respecting `netrw_browse_split`. Override it to open in the previous window.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "netrw",
	callback = function()
		vim.keymap.set("n", "%", function()
			local fname = vim.fn.input("Enter filename: ")
			if fname == "" then
				return
			end

			local dir = vim.b.netrw_curdir or vim.fn.getcwd()
			local path = dir .. "/" .. fname

			if vim.fn.filereadable(path) == 1 or vim.fn.isdirectory(path) == 1 then
				vim.notify("Already exists: " .. fname, vim.log.levels.WARN)
				return
			end

			if fname:match("/$") then
				vim.fn.mkdir(path, "p")
				vim.cmd("edit")
			else
				local f = io.open(path, "w")
				if not f then
					vim.notify("Failed to create: " .. fname, vim.log.levels.ERROR)
					return
				end
				f:close()

				local escaped = vim.fn.fnameescape(path)
				if vim.fn.winnr("#") == 0 then
					vim.cmd("edit " .. escaped)
				else
					vim.cmd("wincmd p")
					vim.cmd("edit " .. escaped)
				end
			end
		end, { buffer = true, silent = true, noremap = true, desc = "Create file in previous window" })
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function(event)
		local map = function(keys, func, desc)
			vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end
		-- See: https://neovim.io/doc/user/news-0.11.html#_defaults
		map("gl", vim.diagnostic.open_float, "Open Diagnostic Float")
		map("K", vim.lsp.buf.hover, "Hover Documentation")
		map("gs", vim.lsp.buf.signature_help, "Signature Documentation")
		map("gD", vim.lsp.buf.declaration, "Goto Declaration")
		map("gd", vim.lsp.buf.definition, "Goto Definition")
		map("<leader>la", vim.lsp.buf.code_action, "Code Action")
		map("<leader>lr", vim.lsp.buf.rename, "Rename all references")
		-- map("<leader>lf", vim.lsp.buf.format, "Format")
		map("<leader>lf", "<cmd>Format<cr>", "Format")
		map("<leader>v", "<cmd>vsplit | lua vim.lsp.buf.definition()<cr>", "Goto Definition in Vertical Split")
	end,
})

-- Abbreviations
vim.cmd([[iabbrev @@ guzjos07@gmail.com]])
vim.cmd([[iabbrev ccopy Copyright 2026 Joshua Guzman, all rights reserved.]])
vim.cmd([[iabbrev ssig --<cr>Joshua Guzman<cr>guzjos07@gmail.com]])
vim.cmd([[iabbrev adn and]])
vim.cmd([[iabbrev waht what]])
vim.cmd([[iabbrev tehn then]])

-- Insert current filename as H1 title (vimwiki)
local function insert_title_as_h1()
	local filename = vim.fn.expand("%:t:r") -- filename without extension

	local title
	if filename:match("^%d%d%d%d%-%d%d%-%d%d$") then
		-- looks like a diary date, keep as-is
		title = filename
	else
		-- turn dashes/underscores into spaces and title-case it
		title = filename:gsub("[-_]", " ")
		title = title:gsub("(%a)([%w]*)", function(first, rest)
			return first:upper() .. rest
		end)
	end

	vim.api.nvim_buf_set_lines(0, 0, 0, false, { "# " .. title, "" })
end

-- vim.keymap.set("n", "<leader>tf", insert_title_as_h1, { desc = "Insert filename as H1 title" })

vim.api.nvim_create_autocmd("BufNewFile", {
	pattern = { vim.fn.expand("~") .. "/vimwiki/*.md" }, -- adjust to your vimwiki path
	callback = function()
		-- defer slightly so the buffer is fully initialized
		vim.schedule(insert_title_as_h1)
	end,
})

-- vim.api.nvim_create_autocmd("BufWritePre", {
-- 	pattern = { "*.md", "*.txt" },
-- 	callback = function()
-- 		-- gggqG reformats the whole buffer using 'textwidth'
-- 		vim.cmd("normal! gggqG")
-- 	end,
-- })

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "c", "python", "lua" },
	callback = function()
		vim.treesitter.start()
	end,
})

-- Start in insert mode in terminal mode
vim.cmd([[autocmd TermOpen term://* startinsert]])

-- vim.api.nvim_create_autocmd("BufNewFile", {
-- 	pattern = "*.c",
-- 	callback = function()
-- 		vim.cmd("0r " .. vim.fn.stdpath("config") .. "/templates/skel.c")
-- 		vim.cmd("$delete _")
-- 		vim.cmd("normal! 4G")
-- 	end,
-- })

vim.api.nvim_create_autocmd("FileType", {
	pattern = "c",
	callback = function()
		vim.opt_local.makeprg = "gcc -Wall %:S -o /tmp/a.out && /tmp/a.out; rm -f /tmp/a.out"
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "c",
	callback = function(args)
		vim.keymap.set("n", "<leader>r", function()
			vim.cmd("write")
			vim.cmd("split | terminal gcc -Wall " .. vim.fn.shellescape(vim.fn.expand("%")) .. " -o /tmp/a.out && /tmp/a.out; rm -f /tmp/a.out")
			vim.cmd("startinsert")
		end, { buffer = args.buf, desc = "Compile and run C file" })
	end,
})

