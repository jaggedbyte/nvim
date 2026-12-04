vim.pack.add({
	{ src = "https://www.github.com/nvim-lua/plenary.nvim" },
	{ src = "https://www.github.com/ibhagwan/fzf-lua" },
	{ src = "https://www.github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://www.github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://www.github.com/tpope/vim-fugitive" },
	{ src = "https://www.github.com/christoomey/vim-tmux-navigator" },
	{ src = "https://www.github.com/stevearc/oil.nvim" },
	{ src = "https://www.github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://www.github.com/akinsho/bufferline.nvim" },
	{ src = "https://www.github.com/folke/todo-comments.nvim" },
	{ src = "https://www.github.com/MeanderingProgrammer/render-markdown.nvim" },

	{ src = "https://www.github.com/neovim/nvim-lspconfig" },
	-- { src = "https://github.com/lewis6991/gitsigns.nvim" },
	-- { src = "https://github.com/saghen/blink.cmp", version = "v1.8.0" },
	-- { src = "https://github.com/echasnovski/mini.snippets" },
	-- { src = "https://github.com/kylechui/nvim-surround" },
	-- { src = "https://github.com/vimwiki/vimwiki" },
	-- { src = "https://github.com/junegunn/vim-easy-align" },
})

local mode = {
	"mode",
	fmt = function(str)
		-- return " " .. str
		-- return " " .. str
		return " " .. str
	end,
}

-- require("mini.snippets").setup({})

-- require("blink.cmp").setup({
-- 	keymap = {
-- 		preset = "default",
-- 		["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
-- 		["<C-e>"] = { "hide", "fallback" },
-- 		["<CR>"] = { "accept", "fallback" },
--
-- 		["<Tab>"] = { "snippet_forward", "fallback" },
-- 		["<S-Tab>"] = { "snippet_backward", "fallback" },
--
-- 		["<Up>"] = { "select_prev", "fallback" },
-- 		["<Down>"] = { "select_next", "fallback" },
-- 		["<C-p>"] = { "select_prev", "fallback_to_mappings" },
-- 		["<C-n>"] = { "select_next", "fallback_to_mappings" },
--
-- 		["<C-b>"] = { "scroll_documentation_up", "fallback" },
-- 		["<C-f>"] = { "scroll_documentation_down", "fallback" },
--
-- 		["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
-- 	},
-- 	appearance = {
-- 		nerd_font_variant = "mono",
-- 	},
-- 	completion = { documentation = { auto_show = false } },
-- 	snippets = { preset = "mini_snippets" },
-- 	sources = {
-- 		default = { "lsp", "path", "snippets", "buffer" },
-- 	},
-- 	fuzzy = { use_frecency = true, implementation = "prefer_rust_with_warning" },
-- })

local mode = {
	"mode",
	fmt = function(str)
		return "\u{e7c5} " .. str
	end,
}

require("lualine").setup({
	options = {
		icons_enabled = true,
		theme = "monolith",
		component_separators = "",
		section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
		disabled_filetypes = {
			statusline = { "neo-tree", "oil", "help", "alpha" },
			winbar = {},
		},
		ignore_focus = {},
		always_divide_middle = true,
		always_show_tabline = false,
		globalstatus = true,
		refresh = {
			statusline = 100,
			tabline = 100,
			winbar = 100,
		},
	},
	sections = {
		lualine_a = { mode },
		lualine_b = { "branch", "diff", "diagnostics" },
		lualine_c = { "filename" },
		lualine_x = {},
		lualine_y = { "filetype" },
		lualine_z = { "progress", "location" },
	},
	tabline = {},
	winbar = {},
	inactive_winbar = {},
	extensions = {},
})

-- require("lualine").setup( {
-- 	options = {
-- 		icons_enabled = true,
-- 		theme = "monolith",
-- 		-- component_separators = { left = "", right = "" },
-- 		-- section_separators = { left = "", right = "" },
-- 		disabled_filetypes = {
-- 			statusline = {
-- 				"neo-tree",
-- 				"oil",
-- 				"help",
-- 				"alpha",
-- 			},
-- 			winbar = {},
-- 		},
-- 		ignore_focus = {},
-- 		always_divide_middle = true,
-- 		always_show_tabline = false,
-- 		globalstatus = true,
-- 		refresh = {
-- 			statusline = 100,
-- 			tabline = 100,
-- 			winbar = 100,
-- 		},
-- 	},
-- 	sections = {
-- 		lualine_a = { mode },
-- 		lualine_b = { "branch", "diff", "diagnostics" },
-- 		lualine_c = { "filename" },
-- 		lualine_x = {},
-- 		-- lualine_x = {
-- 		--   {
-- 		--     require("lazy.status").updates,
-- 		--     cond = require("lazy.status").has_updates,
-- 		--     -- color = { fg = '#ff9e64' },
-- 		--   },
-- 		-- },
-- 		lualine_y = { "filetype" },
-- 		lualine_z = { "progress", "location" },
-- 	},
-- 	tabline = {},
-- 	winbar = {},
-- 	inactive_winbar = {},
-- 	extensions = {},
-- })

require("render-markdown").setup({
	enabled = false,
})

-- local bufferline = require("bufferline")
-- bufferline.setup({
-- 	options = {
-- 		style_preset = {
-- 			bufferline.style_preset.no_italic,
-- 			bufferline.style_preset.minimal,
-- 		},
-- 		mode = "tabs",
-- 	},
-- })

vim.keymap.set("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next todo comment" })

vim.keymap.set("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

require("todo-comments").setup({})

require("oil").setup({
	default_file_explorer = true,
	skip_confirm_for_simple_edits = true,
	columns = {
		"permissions",
		"size",
		"mtime",
	},
	view_options = {
		show_hidden = true, -- dired shows dotfiles by default with -a
		natural_order = true,
		is_hidden_file = function(name, _)
			return name:match("^%.") ~= nil
		end,
	},
	win_options = {
		wrap = false,
		signcolumn = "no",
		cursorcolumn = false,
		foldcolumn = "0",
		spell = false,
		list = false,
		conceallevel = 3,
		concealcursor = "nvic",
	},
})

-- vim.g.vimwiki_path = "~/vimwiki/"
-- vim.g.vimwiki_syntax = "markdown"
-- vim.g.vimwiki_ext = "md"
-- vim.g.vimwiki_global_ext = 0
-- require("gitsigns").setup()

require("nvim-treesitter").install({
	"html",
	"css",
	"json",
	"yaml",
	"markdown",
	"markdown_inline",
	"lua",
	"java",
	"c",
	"python",
})

require("fzf-lua").setup({
	files = {
		-- cmd = "rg --files",
		file_icons = false,
		rg_opts = [[--color=never --files -g "!.git" -g "!.jj"]],
	},
	winopts = {
		preview = {
			default = "bat",
			layout = "horizontal",
		},
	},
	previewers = {
		bat = {
			cmd = "bat",
			args = "--color=always --style=numbers",
		},
	},
})

vim.keymap.set("n", "<leader>f", "<Cmd>FzfLua files<CR>", { desc = "Find files" })
-- vim.keymap.set("n", "<Leader>fc", "<Cmd>FzfLua files cwd='~/.config/nvim' <CR>", { desc = "Search neovim config" })
vim.keymap.set("n", "<leader>h", "<Cmd>FzfLua helptags<CR>", { desc = "Search neovim config" })
vim.keymap.set("n", "<leader><leader>", "<Cmd>FzfLua buffers<CR>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>g", "<Cmd>FzfLua live_grep<CR>", { desc = "Search project" })
vim.keymap.set("n", "<C-g>", "<Cmd>FzfLua git_files<CR>", { desc = "Search project" })
