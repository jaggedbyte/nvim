vim.pack.add({
	{ src = "https://www.github.com/ibhagwan/fzf-lua" },
	{ src = "https://www.github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://www.github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/tpope/vim-fugitive" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/christoomey/vim-tmux-navigator" },
	{ src = "https://github.com/kylechui/nvim-surround" },
	-- { src = "https://github.com/vimwiki/vimwiki" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/junegunn/vim-easy-align" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
})

-- local mode = {
--   "mode",
--   fmt = function(str)
--     -- return " " .. str
--     -- return " " .. str
--     return " " .. str
--   end,
-- }

local opts = {
  options = {
    icons_enabled = true,
    theme = "auto",
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      "neo-tree",
      "oil",
      "help",
      "alpha",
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
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { "filename" },
    lualine_x = {},
    -- lualine_x = {
    --   {
    --     require("lazy.status").updates,
    --     cond = require("lazy.status").has_updates,
    --     -- color = { fg = '#ff9e64' },
    --   },
    -- },
    lualine_y = { "filetype" },
    lualine_z = { "progress", "location" },
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {},
}

require("lualine").setup(opts)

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

vim.api.nvim_create_autocmd("BufRead", {
	once = true,
	callback = function()
		require("gitsigns").setup()
	end,
})

require("gitsigns").setup({
	current_line_blame_opts = {
		delay = 500,
	},
})

require("nvim-treesitter").install({ "lua", "java", "c", "python" })

vim.lsp.enable({ "pyright", "lua_ls", "clangd" })

require("fzf-lua").setup()

vim.keymap.set("n", "<Leader>ff", "<Cmd>FzfLua files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<Leader>fc", "<Cmd>FzfLua files cwd='~/.config/nvim' <CR>", { desc = "Search neovim config" })
vim.keymap.set("n", "<Leader>fh", "<Cmd>FzfLua helptags<CR>", { desc = "Search neovim config" })
vim.keymap.set("n", "<Leader><Leader>", "<Cmd>FzfLua buffers<CR>", { desc = "Find buffers" })
vim.keymap.set("n", "<Leader>fg", "<Cmd>FzfLua live_grep<CR>", { desc = "Search project" })
vim.keymap.set("n", "<C-g>", "<Cmd>FzfLua git_files<CR>", { desc = "Search project" })
