-- monolith-nord.lua
-- A minimal high-contrast dark theme for Neovim.
-- Philosophy: everything is stone. Only keywords, strings, and comments emerge.
-- UI chrome now drawn from the Nord palette (Polar Night / Snow Storm / Frost / Aurora).

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "monolith-nord"
vim.o.background = "dark"

local hi = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- ── Palette ───────────────────────────────────────────────────────────────────
-- Base/UI tones are now Nord's Polar Night + Snow Storm ramp.
-- Keyword/string/type/comment are UNCHANGED from the original — you asked to keep those.
local p = {
	bg = "#2E3440", -- nord0 — near-black canvas
	bg_subtle = "#3B4252", -- nord1 — slightly lifted surface (statusline, float bg)
	bg_select = "#434C5E", -- nord2 — visual selection, cursor line
	border = "#4C566A", -- nord3 — splits, borders, column rules
	fg_dim = "#4C566A", -- nord3 — line numbers, fold markers, non-text
	fg_mute = "#616E88", -- nord3-bright — inactive / secondary UI chrome
	fg_base = "#D8DEE9", -- nord4 — plain code — identifiers, operators, punctuation
	fg_bright = "#ECEFF4", -- nord6 — brightest neutral — used sparingly
	accent = "#88C0D0", -- nord8 — frost accent for titles/matches, used sparingly

	-- kept exactly as-is
	keyword = "#7E9BC4", -- desaturated steel-blue  → keywords, control flow
	string = "#8FA876", -- desaturated sage-green  → string literals
	comment = "#5a5a5a", -- mid-grey, clearly below fg_base → comments
	type = "#A98BB0",

	-- nord aurora, used for diagnostics / git / lualine accents
	red = "#BF616A", -- nord11
	orange = "#D08770", -- nord12
	yellow = "#EBCB8B", -- nord13
	green = "#A3BE8C", -- nord14
	purple = "#B48EAD", -- nord15
}

-- ── Editor Chrome ─────────────────────────────────────────────────────────────
hi("Normal", { fg = p.fg_base, bg = p.bg })
hi("NormalNC", { fg = p.fg_base, bg = p.bg })
hi("NormalFloat", { fg = p.fg_base, bg = p.bg_subtle })
hi("FloatBorder", { fg = p.keyword, bg = p.bg_subtle })
hi("FloatTitle", { fg = p.fg_mute, bg = p.bg_subtle })
hi("CursorLine", { bg = p.bg_select })
hi("CursorColumn", { bg = p.bg_select })
hi("CursorLineNr", { fg = p.keyword, bg = p.bg_select, bold = true })

hi("LineNr", { fg = p.keyword, bg = p.bg })
hi("LineNrAbove", { fg = p.fg_dim, bg = p.bg })
hi("LineNrBelow", { fg = p.fg_dim, bg = p.bg })
hi("SignColumn", { fg = p.fg_dim, bg = p.bg })
hi("FoldColumn", { fg = p.fg_dim, bg = p.bg })
hi("Folded", { fg = p.fg_mute, bg = p.bg_subtle })

hi("StatusLine", { fg = p.fg_mute, bg = p.bg_subtle })
hi("StatusLineNC", { fg = p.fg_dim, bg = p.bg_subtle })
hi("WinBar", { fg = p.fg_mute, bg = p.bg })
hi("WinBarNC", { fg = p.fg_dim, bg = p.bg })
hi("WinSeparator", { fg = p.border })
hi("VertSplit", { fg = p.border })

hi("TabLine", { fg = p.fg_mute, bg = p.bg_subtle })
hi("TabLineSel", { fg = p.fg_bright, bg = p.bg })
hi("TabLineFill", { bg = p.bg_subtle })

hi("Pmenu", { fg = p.fg_base, bg = p.bg_subtle })
hi("PmenuSel", { fg = p.fg_bright, bg = p.bg_select, bold = true })
hi("PmenuSbar", { bg = p.bg_subtle })
hi("PmenuThumb", { bg = p.border })
hi("PmenuKind", { fg = p.fg_mute, bg = p.bg_subtle })
hi("PmenuKindSel", { fg = p.fg_mute, bg = p.bg_select })
hi("PmenuExtra", { fg = p.fg_dim, bg = p.bg_subtle })
hi("PmenuExtraSel", { fg = p.fg_dim, bg = p.bg_select })

hi("Visual", { bg = p.bg_select })
hi("VisualNOS", { bg = p.bg_select })
hi("Search", { fg = p.bg, bg = p.yellow })
hi("IncSearch", { fg = p.bg, bg = p.orange, bold = true })
hi("CurSearch", { fg = p.bg, bg = p.orange, bold = true })
hi("Substitute", { fg = p.bg, bg = p.yellow })

hi("MatchParen", { fg = p.accent, bg = p.bg_select, bold = true })
hi("NonText", { fg = p.fg_dim })
hi("SpecialKey", { fg = p.fg_dim })
hi("Whitespace", { fg = p.fg_dim })
hi("EndOfBuffer", { fg = p.fg_dim })
hi("Conceal", { fg = p.fg_dim })

hi("Directory", { fg = p.fg_base })
hi("Title", { fg = p.accent, bold = true })
hi("Question", { fg = p.fg_base })
hi("MoreMsg", { fg = p.fg_mute })
hi("ModeMsg", { fg = p.fg_mute })
hi("MsgArea", { fg = p.fg_base })
hi("MsgSeparator", { fg = p.border })
hi("ErrorMsg", { fg = p.red, bold = true })
hi("WarningMsg", { fg = p.yellow })

hi("DiffAdd", { bg = "#3B4A3E" })
hi("DiffChange", { bg = "#2E3B4A" })
hi("DiffDelete", { fg = p.fg_dim, bg = "#4A3B3E" })
hi("DiffText", { bg = "#3B4F63", bold = true })
hi("Added", { fg = p.green })
hi("Changed", { fg = p.keyword })
hi("Removed", { fg = p.red })

hi("SpellBad", { undercurl = true, sp = p.red })
hi("SpellCap", { undercurl = true, sp = p.yellow })
hi("SpellRare", { undercurl = true, sp = p.purple })
hi("SpellLocal", { undercurl = true, sp = p.accent })

hi("QuickFixLine", { bg = p.bg_select })
hi("qfLineNr", { fg = p.fg_mute })

-- ── Syntax — the three highlighted groups (unchanged) ────────────────────────
hi("Keyword", { fg = p.keyword, bold = true })
hi("Statement", { fg = p.keyword, bold = true })
hi("Conditional", { fg = p.keyword, bold = true })
hi("Repeat", { fg = p.keyword, bold = true })
hi("Label", { fg = p.keyword, bold = true })
hi("Operator", { fg = p.fg_base })
hi("Exception", { fg = p.keyword, bold = true })
hi("Include", { fg = p.keyword, bold = true })
hi("Define", { fg = p.keyword, bold = true })
hi("Macro", { fg = p.keyword, bold = true })
hi("PreProc", { fg = p.keyword, bold = true })
hi("PreCondit", { fg = p.keyword, bold = true })
hi("StorageClass", { fg = p.type, bold = true })
hi("Structure", { fg = p.type, bold = true })
hi("Typedef", { fg = p.type, bold = true })
hi("Type", { fg = p.type, bold = true })
hi("Boolean", { fg = p.orange, bold = true })

hi("String", { fg = p.string })
hi("Character", { fg = p.string })
hi("Number", { fg = p.orange })
hi("Float", { fg = p.orange })
hi("SpecialChar", { fg = p.string })

hi("Comment", { fg = p.comment, italic = true })
hi("SpecialComment", { fg = p.comment, italic = true })
hi("Todo", { fg = p.fg_mute, bg = p.bg_subtle, bold = true })

hi("Identifier", { fg = p.fg_base })
hi("Function", { fg = p.fg_base })
hi("Constant", { fg = p.type })
hi("Special", { fg = p.fg_base })
hi("Delimiter", { fg = p.fg_base })
hi("Tag", { fg = p.fg_base })
hi("Debug", { fg = p.fg_base })
hi("Underlined", { underline = true })
hi("Ignore", { fg = p.fg_dim })
hi("Error", { fg = p.red, bold = true, underline = true })

-- ── Treesitter ────────────────────────────────────────────────────────────────
hi("@keyword", { fg = p.keyword, bold = true })
hi("@keyword.import", { fg = p.keyword, bold = true })
hi("@keyword.operator", { fg = p.fg_base })
hi("@keyword.return", { fg = p.keyword, bold = true })
hi("@keyword.conditional", { fg = p.keyword, bold = true })
hi("@keyword.repeat", { fg = p.keyword, bold = true })
hi("@keyword.exception", { fg = p.keyword, bold = true })
hi("@keyword.type", { fg = p.type, bold = true })
hi("@keyword.modifier", { fg = p.keyword, bold = true })
hi("@keyword.coroutine", { fg = p.keyword, bold = true })
hi("@keyword.function", { fg = p.keyword, bold = true })
hi("@keyword.debug", { fg = p.keyword, bold = true })
hi("@conditional", { fg = p.keyword, bold = true })
hi("@repeat", { fg = p.keyword, bold = true })
hi("@include", { fg = p.keyword, bold = true })
hi("@exception", { fg = p.keyword, bold = true })
hi("@type.builtin", { fg = p.type, bold = true })
hi("@type", { fg = p.type, bold = true })
hi("@storageclass", { fg = p.type, bold = true })
hi("@attribute", { fg = p.keyword, bold = true })
hi("@attribute.builtin", { fg = p.keyword, bold = true })

hi("@string", { link = "String" })
hi("@string.documentation", { link = "String" })
hi("@string.regexp", { link = "String" })
hi("@string.escape", { fg = p.fg_mute })
hi("@string.special", { link = "String" })
hi("@string.special.url", { fg = p.accent, underline = true })
hi("@string.special.path", { link = "String" })
hi("@character", { link = "String" })
hi("@character.special", { link = "String" })

hi("@comment", { link = "Comment" })
hi("@comment.documentation", { link = "Comment" })
hi("@comment.error", { fg = p.comment, italic = true })
hi("@comment.warning", { fg = p.comment, italic = true })
hi("@comment.todo", { link = "Todo" })
hi("@comment.note", { link = "Comment" })

hi("@variable", { fg = p.fg_base })
hi("@variable.builtin", { fg = p.fg_base })
hi("@variable.parameter", { fg = p.fg_base })
hi("@variable.member", { fg = p.fg_base })
hi("@constant", { fg = p.type })
hi("@constant.builtin", { fg = p.type })
hi("@constant.macro", { fg = p.type })
hi("@function", { fg = p.fg_base })
hi("@function.builtin", { fg = p.fg_base })
hi("@function.macro", { fg = p.fg_base })
hi("@function.call", { fg = p.fg_base })
hi("@function.method", { fg = p.fg_base })
hi("@function.method.call", { fg = p.fg_base })
hi("@constructor", { fg = p.fg_base })
hi("@type.qualifier", { fg = p.type, bold = true })
hi("@number", { fg = p.orange })
hi("@number.float", { fg = p.orange })
hi("@boolean", { fg = p.orange, bold = true })
hi("@operator", { fg = p.fg_base })
hi("@punctuation.bracket", { fg = p.fg_base })
hi("@punctuation.delimiter", { fg = p.fg_base })
hi("@punctuation.special", { fg = p.fg_base })
hi("@label", { fg = p.keyword, bold = true })
hi("@namespace", { fg = p.fg_base })
hi("@module", { fg = p.fg_base })
hi("@module.builtin", { fg = p.fg_base })
hi("@tag", { fg = p.fg_base })
hi("@tag.builtin", { fg = p.fg_base })
hi("@tag.attribute", { fg = p.fg_base })
hi("@tag.delimiter", { fg = p.fg_base })
hi("@property", { fg = p.fg_base })
hi("@field", { fg = p.fg_base })
hi("@parameter", { fg = p.fg_base })
hi("@preproc", { fg = p.keyword, bold = true })
hi("@define", { fg = p.keyword, bold = true })
hi("@text", { fg = p.fg_base })
hi("@text.title", { fg = p.accent, bold = true })
hi("@text.emphasis", { italic = true })
hi("@text.strong", { bold = true })
hi("@text.underline", { underline = true })
hi("@text.strike", { strikethrough = true })
hi("@text.uri", { fg = p.accent, underline = true })
hi("@text.reference", { fg = p.fg_base })
hi("@text.literal", { link = "String" })

-- ── LSP Semantic Tokens ───────────────────────────────────────────────────────
hi("@lsp.type.keyword", { fg = p.keyword, bold = true })
hi("@lsp.type.string", { link = "String" })
hi("@lsp.type.comment", { link = "Comment" })
hi("@lsp.type.number", { fg = p.fg_base })
hi("@lsp.type.variable", { fg = p.fg_base })
hi("@lsp.type.parameter", { fg = p.fg_base })
hi("@lsp.type.property", { fg = p.fg_base })
hi("@lsp.type.function", { fg = p.fg_base })
hi("@lsp.type.method", { fg = p.fg_base })
hi("@lsp.type.macro", { fg = p.type, bold = true })
hi("@lsp.type.namespace", { fg = p.type, bold = true })
hi("@lsp.type.type", { fg = p.type, bold = true })
hi("@lsp.type.typeParameter", { fg = p.type, bold = true })
hi("@lsp.type.struct", { fg = p.type, bold = true })
hi("@lsp.type.enum", { fg = p.type, bold = true })
hi("@lsp.type.enumMember", { fg = p.type, bold = true })
hi("@lsp.type.interface", { fg = p.type, bold = true })
hi("@lsp.type.class", { fg = p.type, bold = true })
hi("@lsp.type.decorator", { fg = p.keyword, bold = true })
hi("@lsp.type.operator", { fg = p.fg_base })
hi("@lsp.type.modifier", { fg = p.keyword, bold = true })
hi("@lsp.mod.deprecated", { strikethrough = true })

-- ── LSP Diagnostics ───────────────────────────────────────────────────────────
hi("DiagnosticError", { fg = p.red })
hi("DiagnosticWarn", { fg = p.yellow })
hi("DiagnosticInfo", { fg = p.accent })
hi("DiagnosticHint", { fg = "#8FBCBB" }) -- nord7

hi("DiagnosticOk", { fg = p.green })

hi("DiagnosticUnderlineError", { undercurl = true, sp = p.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = p.yellow })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = p.accent })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = "#8FBCBB" })

hi("DiagnosticVirtualTextError", { fg = p.red, italic = true })
hi("DiagnosticVirtualTextWarn", { fg = p.yellow, italic = true })
hi("DiagnosticVirtualTextInfo", { fg = p.accent, italic = true })
hi("DiagnosticVirtualTextHint", { fg = "#8FBCBB", italic = true })

hi("DiagnosticSignError", { fg = p.red, bg = p.bg })
hi("DiagnosticSignWarn", { fg = p.yellow, bg = p.bg })
hi("DiagnosticSignInfo", { fg = p.accent, bg = p.bg })
hi("DiagnosticSignHint", { fg = "#8FBCBB", bg = p.bg })

-- ── LSP UI ────────────────────────────────────────────────────────────────────
hi("LspReferenceText", { bg = p.bg_select })
hi("LspReferenceRead", { bg = p.bg_select })
hi("LspReferenceWrite", { bg = p.bg_select, bold = true })
hi("LspInlayHint", { fg = p.fg_dim, bg = p.bg_subtle, italic = true })
hi("LspCodeLens", { fg = p.fg_dim, italic = true })
hi("LspSignatureActiveParameter", { fg = p.fg_bright, bold = true, underline = true })

-- ── Telescope ─────────────────────────────────────────────────────────────────
hi("TelescopeNormal", { fg = p.fg_base, bg = p.bg_subtle })
hi("TelescopeBorder", { fg = p.border, bg = p.bg_subtle })
hi("TelescopeTitle", { fg = p.fg_mute, bg = p.bg_subtle })
hi("TelescopePromptNormal", { fg = p.fg_bright, bg = p.bg_select })
hi("TelescopePromptBorder", { fg = p.border, bg = p.bg_select })
hi("TelescopePromptTitle", { fg = p.fg_mute, bg = p.bg_select })
hi("TelescopePromptPrefix", { fg = p.accent, bg = p.bg_select })
hi("TelescopePromptCounter", { fg = p.fg_dim, bg = p.bg_select })
hi("TelescopeResultsNormal", { fg = p.fg_base, bg = p.bg_subtle })
hi("TelescopeSelectionCaret", { fg = p.accent, bg = p.bg_select })
hi("TelescopeSelection", { fg = p.fg_bright, bg = p.bg_select })
hi("TelescopeMatching", { fg = p.accent, bold = true })
hi("TelescopePreviewNormal", { fg = p.fg_base, bg = p.bg })
hi("TelescopePreviewBorder", { fg = p.border, bg = p.bg })
hi("TelescopePreviewTitle", { fg = p.fg_mute, bg = p.bg })

-- ── nvim-tree / neo-tree ──────────────────────────────────────────────────────
hi("NvimTreeNormal", { fg = p.fg_base, bg = p.bg_subtle })
hi("NvimTreeRootFolder", { fg = p.fg_mute, bold = true })
hi("NvimTreeFolderName", { fg = p.fg_base })
hi("NvimTreeOpenedFolderName", { fg = p.fg_bright })
hi("NvimTreeFolderIcon", { fg = p.accent })
hi("NvimTreeEmptyFolderName", { fg = p.fg_dim })
hi("NvimTreeFileName", { fg = p.fg_base })
hi("NvimTreeOpenedFile", { fg = p.fg_bright })
hi("NvimTreeIndentMarker", { fg = p.fg_dim })
hi("NvimTreeGitDirty", { fg = p.keyword })
hi("NvimTreeGitNew", { fg = p.green })
hi("NvimTreeGitDeleted", { fg = p.red })

-- ── gitsigns ──────────────────────────────────────────────────────────────────
hi("GitSignsAdd", { fg = p.green, bg = p.bg })
hi("GitSignsChange", { fg = p.keyword, bg = p.bg })
hi("GitSignsDelete", { fg = p.red, bg = p.bg })
hi("GitSignsAddNr", { fg = p.green, bg = p.bg })
hi("GitSignsChangeNr", { fg = p.keyword, bg = p.bg })
hi("GitSignsDeleteNr", { fg = p.red, bg = p.bg })
hi("GitSignsAddLn", { bg = "#3B4A3E" })
hi("GitSignsChangeLn", { bg = "#2E3B4A" })
hi("GitSignsDeleteLn", { bg = "#4A3B3E" })

-- ── which-key ─────────────────────────────────────────────────────────────────
hi("WhichKey", { fg = p.fg_base })
hi("WhichKeyDesc", { fg = p.fg_mute })
hi("WhichKeyGroup", { fg = p.keyword })
hi("WhichKeySeparator", { fg = p.fg_dim })
hi("WhichKeyBorder", { fg = p.border })
hi("WhichKeyNormal", { bg = p.bg_subtle })

-- ── indent-blankline ──────────────────────────────────────────────────────────
hi("IblIndent", { fg = p.fg_dim })
hi("IblScope", { fg = p.border })
hi("IndentBlanklineChar", { fg = p.fg_dim })
hi("IndentBlanklineContextChar", { fg = p.border })

-- ── nvim-cmp ──────────────────────────────────────────────────────────────────
hi("CmpItemAbbr", { fg = p.fg_base })
hi("CmpItemAbbrMatch", { fg = p.accent, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = p.accent, bold = true })
hi("CmpItemAbbrDeprecated", { fg = p.fg_dim, strikethrough = true })
hi("CmpItemMenu", { fg = p.fg_dim, italic = true })
hi("CmpItemKind", { fg = p.fg_mute })

-- ── Lualine Integration ───────────────────────────────────────────────────────
-- Nord-style mode colors: each mode's "a" segment pops in an aurora hue against
-- the Polar Night background, matching classic Nord lualine themes instead of
-- the previous all-grey statusline.
package.loaded["lualine.themes.monolith"] = {
	normal = {
		a = { fg = p.bg, bg = p.keyword, bold = true }, -- frost blue
		b = { fg = p.fg_base, bg = p.bg_select },
		c = { fg = p.fg_mute, bg = p.bg_subtle },
	},
	insert = {
		a = { fg = p.bg, bg = p.green, bold = true },
		b = { fg = p.fg_base, bg = p.bg_select },
		c = { fg = p.fg_mute, bg = p.bg_subtle },
	},
	visual = {
		a = { fg = p.bg, bg = p.purple, bold = true },
		b = { fg = p.fg_base, bg = p.bg_select },
		c = { fg = p.fg_mute, bg = p.bg_subtle },
	},
	replace = {
		a = { fg = p.bg, bg = p.red, bold = true },
		b = { fg = p.fg_base, bg = p.bg_select },
		c = { fg = p.fg_mute, bg = p.bg_subtle },
	},
	command = {
		a = { fg = p.bg, bg = p.yellow, bold = true },
		b = { fg = p.fg_base, bg = p.bg_select },
		c = { fg = p.fg_mute, bg = p.bg_subtle },
	},
	inactive = {
		a = { fg = p.fg_dim, bg = p.bg_subtle },
		b = { fg = p.fg_dim, bg = p.bg_subtle },
		c = { fg = p.fg_dim, bg = p.bg_subtle },
	},
}
