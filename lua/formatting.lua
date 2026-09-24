local M = {}

-- User-configurable: filetype -> shell command (stdin/stdout)
M.formatters = {
	lua = "stylua -",
	-- javascript = "prettier --stdin-filepath %",
	c = "clang-format -assume-filename=%",
}

local function format_buffer(bufnr)
	bufnr = bufnr or vim.api.nvim_get_current_buf()
	local ft = vim.bo[bufnr].filetype
	local cmd = M.formatters[ft]

	if cmd then
		-- Replace % with actual buffer path for tools that need it
		local bufname = vim.api.nvim_buf_get_name(bufnr)
		local resolved = cmd:gsub("%%", bufname)
		local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
		local input = table.concat(lines, "\n")
		local output = vim.fn.system(resolved, input)
		if vim.v.shell_error == 0 then
			local formatted = vim.split(output, "\n", { plain = true })
			-- Remove trailing empty line that shell commands often append
			if formatted[#formatted] == "" then
				table.remove(formatted)
			end
			vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, formatted)
		else
			vim.notify("Formatter failed for filetype: " .. ft, vim.log.levels.ERROR)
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
-- 	callback = function(args)
-- 		format_buffer(args.buf)
-- 	end,
-- })

return M
