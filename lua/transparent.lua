-- transparent.lua
-- Toggle background transparency for duskfell (or any colorscheme) so your
-- terminal emulator's background shows through.
--
-- Usage:
--   require("transparent").toggle()   -- flip on/off
--   require("transparent").enable()   -- force on
--   require("transparent").disable()  -- force off (restores colorscheme bg)
--
-- Suggested keymap (put in your keymaps file / init.lua):
--   vim.keymap.set("n", "<leader>ut", require("transparent").toggle,
--     { desc = "Toggle background transparency" })

local M = {}

-- Groups whose background is purely structural (editor chrome) — safe to
-- strip for transparency. Deliberately excludes groups where bg carries
-- meaning: Search/IncSearch/Substitute, Visual, CursorLine, Diff*, Todo,
-- @text.warning/danger/note, DiagnosticVirtualText*.
M.groups = {
	"Normal",
	"NormalNC",
	"NormalFloat",
	"FloatBorder",
	"FloatTitle",
	"SignColumn",
	"FoldColumn",
	"LineNr",
	"LineNrAbove",
	"LineNrBelow",
	"CursorLineNr",
	"EndOfBuffer",
	"StatusLine",
	"StatusLineNC",
	"WinBar",
	"WinBarNC",
	"TabLine",
	"TabLineFill",
	"TabLineSel",
	"Pmenu",
	"PmenuSbar",
	"PmenuThumb",
	"PmenuKind",
	"WinSeparator",
	"VertSplit",
	"TelescopeNormal",
	"TelescopeBorder",
	"TelescopePromptNormal",
	"TelescopePromptBorder",
	"TelescopeResultsNormal",
	"TelescopePreviewNormal",
	"WhichKeyFloat",
	"WhichKeyNormal",
	"NeoTreeNormal",
	"NeoTreeNormalNC",
	"NvimTreeNormal",
	"NvimTreeNormalNC",
}

local saved = {}
M.enabled = false

local function get_hl(group)
	local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
	if not ok then
		return {}
	end
	return hl
end

-- nvim_get_hl() returns vim.api.keyset.get_hl_info, which includes
-- read-only/output-only fields (e.g. `default`, cterm variants) that
-- vim.api.keyset.highlight (the set_hl input type) doesn't accept.
-- Build a clean input table with just the fields we read/write.
local function to_set_hl_opts(hl)
	return {
		fg = hl.fg,
		bg = hl.bg,
		sp = hl.sp,
		bold = hl.bold,
		italic = hl.italic,
		underline = hl.underline,
		undercurl = hl.undercurl,
		strikethrough = hl.strikethrough,
		reverse = hl.reverse,
		nocombine = hl.nocombine,
		blend = hl.blend,
	}
end

function M.enable()
	for _, group in ipairs(M.groups) do
		local hl = get_hl(group)
		-- remember current bg so disable() can restore it exactly
		saved[group] = hl.bg
		local opts = to_set_hl_opts(hl)
		opts.bg = nil
		vim.api.nvim_set_hl(0, group, opts)
	end
	M.enabled = true
end

function M.disable()
	for _, group in ipairs(M.groups) do
		local hl = get_hl(group)
		local opts = to_set_hl_opts(hl)
		opts.bg = saved[group]
		vim.api.nvim_set_hl(0, group, opts)
	end
	M.enabled = false
end

function M.toggle()
	if M.enabled then
		M.disable()
	else
		M.enable()
	end
end

---------------------------------------------------------------------------
-- Reset on colorscheme change
---------------------------------------------------------------------------
-- Without this, `saved` keeps holding bg colors captured from whichever
-- scheme was active the first time enable() ran, so disable() after
-- switching schemes restores the WRONG (old) colors. And if transparency
-- was already on when you switch, the new scheme's ColorScheme autocmd
-- fires while our stripped (nil) backgrounds are still in effect, so a
-- naive re-capture would save nils instead of the new scheme's real bg.
--
-- Fix: on every ColorScheme event, wipe `saved` outright. If transparency
-- was on at the time of the switch, immediately re-run enable() so it
-- captures the NEW scheme's real backgrounds before stripping them again
-- (this also keeps transparency visually "on" through the switch instead
-- of flashing opaque for a frame).
local group = vim.api.nvim_create_augroup("TransparentColorschemeReset", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
	group = group,
	callback = function()
		local was_enabled = M.enabled
		saved = {}
		M.enabled = false
		if was_enabled then
			M.enable()
		end
	end,
})

return M
