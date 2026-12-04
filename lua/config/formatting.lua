local M = {}
local prettier_config = vim.fn.stdpath("config") .. "/prettier.json"

local prettier = { "prettier", "--config", prettier_config, "--stdin-filepath", "%" }

-- User-configurable: filetype -> command as an argument list (stdin/stdout)
-- "%" is replaced with the buffer's file path
M.formatters = {
	lua = { "stylua", "-" },
	css = prettier,
	html = prettier,
	json = prettier,
	markdown = prettier,
	toml = { "taplo", "fmt", "-" },
	c = { "clang-format", "-assume-filename=%" },
	tex = { "tex-fmt", "--stdin" },
	sh = { "shfmt", "-" },
	zsh = { "shfmt", "-" },
	python = { "ruff", "format", "-" },
}

local function format_buffer(bufnr)
	bufnr = bufnr or vim.api.nvim_get_current_buf()
	local ft = vim.bo[bufnr].filetype
	local cmd = M.formatters[ft]

	if cmd then
		-- Replace % with the actual buffer path for tools that need it
		local bufname = vim.api.nvim_buf_get_name(bufnr)
		local args = vim.tbl_map(function(a)
			return (a:gsub("%%", function()
				return bufname
			end))
		end, cmd)

		if vim.fn.executable(args[1]) == 0 then
			vim.notify(args[1] .. " not found in PATH", vim.log.levels.ERROR)
			return
		end

		local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
		local res = vim.system(args, { stdin = table.concat(lines, "\n") .. "\n" }):wait()

		if res.code == 0 then
			local formatted = vim.split(res.stdout, "\n", { plain = true })
			-- Remove trailing empty line that shell commands often append
			if formatted[#formatted] == "" then
				table.remove(formatted)
			end
			vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, formatted)
		else
			local first_line = (res.stderr or ""):match("[^\n]+") or "unknown error"
			vim.notify(("Formatter failed for %s: %s"):format(ft, first_line), vim.log.levels.WARN)
		end
	else
		-- No external formatter: try LSP
		local formatted_via_lsp = false
		for _, cl in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
			if cl:supports_method("textDocument/formatting") then
				vim.lsp.buf.format({ bufnr = bufnr, async = false })
				formatted_via_lsp = true
				break
			end
		end
		if not formatted_via_lsp then
			vim.notify("No formatter or LSP formatting available for filetype: " .. ft, vim.log.levels.WARN)
		end
	end
end

vim.api.nvim_create_user_command("Format", function()
	format_buffer(0)
end, { desc = "Format the current buffer using configured formatter or LSP" })

-- vim.api.nvim_create_autocmd("BufWritePre", {
-- 	pattern = {
-- 		"*.lua",
-- 		"*.py",
-- 		"*.c",
-- 		"*.h",
-- 		"*.md",
-- 		"*.tex",
-- 		"*.html",
-- 		"*.css",
-- 		"*.toml",
-- 	},
-- 	callback = function(args)
-- 		format_buffer(args.buf)
-- 	end,
-- })

return M
