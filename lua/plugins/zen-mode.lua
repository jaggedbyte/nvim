--- zen-mode.lua: a minimal, distraction-free writing/coding mode for Neovim.
---
--- Install: save as `~/.config/nvim/lua/zen-mode.lua`, then add this to init.lua:
---
---     require("zen-mode")
---
--- Usage:
---   <leader>z   toggle zen mode
---   :ZenMode    toggle zen mode
---
--- Optional configuration (call after the require):
---
---     require("zen-mode").setup({ width = 80, keymap = "<leader>Z" })
---
--- How it works: the current buffer is shown in a centered floating window,
--- on top of a full-screen backdrop that hides every other window. Global UI
--- options (tabline, statusline, cmdline, ...) are saved and restored on exit.
--- Requires Neovim 0.7+ (0.8+ to also hide the command line).

local M = {}

local defaults = {
	width = 100, -- width of the centered text column
	keymap = "<leader>z", -- normal-mode toggle mapping; set to false to disable
	hide_cmdline = true, -- also hide the command line (cmdheight=0, Neovim 0.8+)
	render_markdown = true, -- enable render-markdown.nvim in zen mode, disable it outside
}

local AUGROUP = "ZenMode"
local BACKDROP_HL = "ZenModeBackdrop"

-- Global options we change while zen mode is active (and restore afterwards).
local GLOBAL_OPTIONS = { "laststatus", "showtabline", "cmdheight", "showmode", "ruler", "showcmd" }

local config = vim.deepcopy(defaults)

--- Active session, or nil when zen mode is off (the default).
--- Fields: origin_win, zen_win, backdrop_win, saved_options
local state = nil

-- Global UI ------------------------------------------------------------------

local function save_global_options()
	local saved = {}
	for _, name in ipairs(GLOBAL_OPTIONS) do
		saved[name] = vim.o[name]
	end
	return saved
end

local function restore_global_options(saved)
	for name, value in pairs(saved) do
		vim.o[name] = value
	end
end

local function hide_global_ui()
	vim.o.laststatus = 0
	vim.o.showtabline = 0
	vim.o.showmode = false
	vim.o.ruler = false
	vim.o.showcmd = false
	if config.hide_cmdline and vim.fn.has("nvim-0.8") == 1 then
		vim.o.cmdheight = 0
	end
end

--- Turn render-markdown.nvim on or off. Errors are swallowed so zen mode still
--- works if the plugin is missing or not loaded yet.
local function set_markdown_rendering(enabled)
	if not config.render_markdown then
		return
	end
	pcall(vim.cmd, "RenderMarkdown " .. (enabled and "enable" or "disable"))
end

-- Windows --------------------------------------------------------------------

--- Height of the area windows can occupy (everything except the command line).
local function editor_height()
	return vim.o.lines - vim.o.cmdheight
end

local function centered_window_config()
	local width = math.min(config.width, vim.o.columns)
	return {
		relative = "editor",
		width = width,
		height = editor_height(),
		row = 0,
		col = math.floor((vim.o.columns - width) / 2),
	}
end

local function backdrop_window_config()
	return {
		relative = "editor",
		width = vim.o.columns,
		height = editor_height(),
		row = 0,
		col = 0,
	}
end

--- The backdrop matches the colorscheme background; re-defined on :colorscheme.
local function define_backdrop_highlight()
	vim.api.nvim_set_hl(0, BACKDROP_HL, { link = "Normal", default = true })
end

local function open_backdrop_window()
	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"

	local win = vim.api.nvim_open_win(
		buf,
		false,
		vim.tbl_extend("force", backdrop_window_config(), {
			style = "minimal",
			focusable = false,
			zindex = 40,
			noautocmd = true,
		})
	)
	vim.wo[win].winhighlight = "NormalFloat:" .. BACKDROP_HL
	return win
end

local function open_centered_window(buf, cursor)
	local win = vim.api.nvim_open_win(
		buf,
		true,
		vim.tbl_extend("force", centered_window_config(), {
			style = "minimal", -- no numbers, signcolumn, foldcolumn, cursorline, `~` filler
			zindex = 45,
		})
	)
	vim.wo[win].winhighlight = "NormalFloat:Normal"
	vim.api.nvim_win_set_cursor(win, cursor)
	return win
end

local function relayout()
	if not state then
		return
	end
	vim.api.nvim_win_set_config(state.backdrop_win, backdrop_window_config())
	vim.api.nvim_win_set_config(state.zen_win, centered_window_config())
end

local function close_window(win)
	if vim.api.nvim_win_is_valid(win) then
		pcall(vim.api.nvim_win_close, win, true)
	end
end

-- Autocommands ---------------------------------------------------------------

local function register_autocmds(zen_win)
	local group = vim.api.nvim_create_augroup(AUGROUP, { clear = true })

	-- Keep the layout correct when the terminal is resized.
	vim.api.nvim_create_autocmd("VimResized", { group = group, callback = relayout })

	-- Colorschemes clear custom highlight groups, so define ours again.
	vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = define_backdrop_highlight })

	-- If the zen window is closed by other means (e.g. :q), tear everything down.
	vim.api.nvim_create_autocmd("WinClosed", {
		group = group,
		pattern = tostring(zen_win),
		callback = function()
			vim.schedule(M.disable)
		end,
	})
end

-- Public API -----------------------------------------------------------------

function M.is_enabled()
	return state ~= nil
end

function M.enable()
	if state then
		return
	end

	local origin_win = vim.api.nvim_get_current_win()
	local buf = vim.api.nvim_get_current_buf()
	local cursor = vim.api.nvim_win_get_cursor(origin_win)

	local saved_options = save_global_options()
	hide_global_ui()
	define_backdrop_highlight()

	local backdrop_win = open_backdrop_window()
	local zen_win = open_centered_window(buf, cursor)

	state = {
		origin_win = origin_win,
		zen_win = zen_win,
		backdrop_win = backdrop_win,
		saved_options = saved_options,
	}
	register_autocmds(zen_win)
	set_markdown_rendering(true)
end

function M.disable()
	if not state then
		return
	end

	local session = state
	state = nil -- clear first so nothing below can re-enter disable()
	pcall(vim.api.nvim_del_augroup_by_name, AUGROUP)

	-- Remember where the user ended up so the original window can follow.
	local buf, cursor
	if vim.api.nvim_win_is_valid(session.zen_win) then
		buf = vim.api.nvim_win_get_buf(session.zen_win)
		cursor = vim.api.nvim_win_get_cursor(session.zen_win)
	end

	close_window(session.zen_win)
	close_window(session.backdrop_win)
	restore_global_options(session.saved_options)
	set_markdown_rendering(false)

	if vim.api.nvim_win_is_valid(session.origin_win) then
		vim.api.nvim_set_current_win(session.origin_win)
		if buf and vim.api.nvim_win_get_buf(session.origin_win) ~= buf then
			pcall(vim.api.nvim_win_set_buf, session.origin_win, buf)
		end
		if cursor then
			pcall(vim.api.nvim_win_set_cursor, session.origin_win, cursor)
		end
	end
end

function M.toggle()
	if state then
		M.disable()
	else
		M.enable()
	end
end

--- Apply user options and register the `:ZenMode` command and keymap.
--- Called automatically with defaults on `require("zen-mode")`.
function M.setup(opts)
	config = vim.tbl_deep_extend("force", defaults, opts or {})

	vim.api.nvim_create_user_command("ZenMode", M.toggle, { desc = "Toggle zen mode" })

	if config.keymap then
		vim.keymap.set("n", config.keymap, M.toggle, { desc = "Toggle zen mode" })
	end

	if state then
		relayout()
	end
end

M.setup()

return M
