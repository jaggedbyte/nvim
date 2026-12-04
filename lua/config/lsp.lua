-- vim.api.nvim_create_autocmd("LspAttach", {
-- 	callback = function(ev)
-- 		local client = vim.lsp.get_client_by_id(ev.data.client_id)
-- 		if client ~= nil and client:supports_method("textDocument/completion") then
-- 			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = false })
-- 		end
-- 	end,
-- })

vim.diagnostic.config({
	underline = { severity = vim.diagnostic.severity.ERROR },
	update_in_insert = false,
	severity_sort = true,
	virtual_text = { current_line = true },
	float = {
		border = "rounded",
		source = "if_many",
	},
	signs = vim.g.have_nerd_font and {
		text = {
			-- [vim.diagnostic.severity.ERROR] = "󰅚 ",
			-- [vim.diagnostic.severity.WARN] = "󰀪 ",
			-- [vim.diagnostic.severity.INFO] = "󰋽 ",
			-- [vim.diagnostic.severity.HINT] = "󰌶 ",

			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = " ",
		},
	} or {},
})

-- vim.lsp.enable('clangd')
-- vim.lsp.enable('lua_ls')
