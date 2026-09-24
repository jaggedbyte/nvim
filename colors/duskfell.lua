-- colors/duskfell.lua
-- duskfell.nvim — a minimal dusk-lakeside colorscheme
-- Inspired by an A-frame cabin glowing under a sunset behind teal
-- mountains and a mirrored lake.
--
-- Usage:
--   vim.cmd [[ colorscheme duskfell ]]

if vim.g.colors_name then
	vim.api.nvim_command("hi clear")
end
if vim.fn.exists("syntax_on") == 1 then
	vim.api.nvim_command("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "duskfell"

---------------------------------------------------------------------------
-- Palette
---------------------------------------------------------------------------
local p = {
	-- backgrounds (night sky -> deep water)
	bg0 = "#0a1620", -- darkest: sky top / floats
	bg1 = "#0d2130", -- main editor background
	bg2 = "#122a3b", -- statusline, popups
	bg3 = "#1a3646", -- cursorline, selection edges
	bg_alt = "#0a1a24", -- pine silhouette black

	-- foregrounds (mist / cabin walls)
	fg0 = "#eef4f1", -- brightest text (rare)
	fg1 = "#dce8e4", -- cabin wall white — main text
	fg2 = "#aebfc0", -- dimmer text
	muted = "#6f8689", -- comments, line numbers

	-- lake / aurora teal-green family
	teal = "#2ec9b0",
	teal_dim = "#1f8f7d",
	aqua = "#4de3c8",
	mint = "#7be8c9",

	-- sunset amber family
	amber = "#f2a93b",
	amber_soft = "#fce8a8",
	gold = "#f7c65c",
	ember = "#e0813f",

	-- sky blues (mountains)
	blue = "#4f86a8",
	blue_dim = "#2f5a72",
	slate = "#5b7c96",

	-- accents
	red = "#e0708a",
	purple = "#8f8fd1",

	none = "NONE",
}

---------------------------------------------------------------------------
-- Highlight helper
---------------------------------------------------------------------------
local function hi(group, opts)
	if opts.link then
		vim.api.nvim_set_hl(0, group, { link = opts.link })
		return
	end
	vim.api.nvim_set_hl(0, group, {
		fg = opts.fg,
		bg = opts.bg,
		sp = opts.sp,
		bold = opts.bold,
		italic = opts.italic,
		underline = opts.underline,
		undercurl = opts.undercurl,
		strikethrough = opts.strikethrough,
		reverse = opts.reverse,
		nocombine = opts.nocombine,
	})
end

---------------------------------------------------------------------------
-- Editor UI
---------------------------------------------------------------------------
hi("Normal", { fg = p.fg1, bg = p.bg1 })
hi("NormalFloat", { fg = p.fg1, bg = p.bg2 })
hi("NormalNC", { fg = p.fg1, bg = p.bg1 })
hi("FloatBorder", { fg = p.blue_dim, bg = p.bg2 })
hi("FloatTitle", { fg = p.amber, bg = p.bg2, bold = true })

hi("Cursor", { fg = p.bg1, bg = p.amber })
hi("CursorLine", { bg = p.bg2 })
hi("CursorLineNr", { fg = p.amber, bold = true })
hi("CursorColumn", { bg = p.bg2 })
hi("ColorColumn", { bg = p.bg2 })

hi("LineNr", { fg = p.muted })
hi("SignColumn", { fg = p.muted, bg = p.bg1 })
hi("FoldColumn", { fg = p.muted, bg = p.bg1 })
hi("Folded", { fg = p.fg2, bg = p.bg2, italic = true })

hi("VertSplit", { fg = p.bg3 })
hi("WinSeparator", { fg = p.bg3 })

hi("Visual", { bg = p.bg3 })
hi("VisualNOS", { bg = p.bg3 })

hi("Search", { fg = p.bg0, bg = p.amber })
hi("IncSearch", { fg = p.bg0, bg = p.gold })
hi("CurSearch", { fg = p.bg0, bg = p.gold })
hi("Substitute", { fg = p.bg0, bg = p.teal })

hi("MatchParen", { fg = p.amber, bold = true, underline = true })

hi("Pmenu", { fg = p.fg1, bg = p.bg2 })
hi("PmenuSel", { fg = p.bg0, bg = p.teal })
hi("PmenuSbar", { bg = p.bg3 })
hi("PmenuThumb", { bg = p.blue_dim })
hi("PmenuKind", { fg = p.aqua, bg = p.bg2 })
hi("PmenuKindSel", { fg = p.bg0, bg = p.teal })
hi("PmenuExtra", { fg = p.muted, bg = p.bg2 })
hi("WildMenu", { fg = p.bg0, bg = p.teal })

hi("StatusLine", { fg = p.fg1, bg = p.bg2 })
hi("StatusLineNC", { fg = p.muted, bg = p.bg2 })
hi("TabLine", { fg = p.muted, bg = p.bg2 })
hi("TabLineFill", { bg = p.bg2 })
hi("TabLineSel", { fg = p.amber, bg = p.bg1, bold = true })

hi("Title", { fg = p.amber, bold = true })
hi("Directory", { fg = p.teal })
hi("ErrorMsg", { fg = p.red })
hi("WarningMsg", { fg = p.amber })
hi("MoreMsg", { fg = p.teal })
hi("Question", { fg = p.aqua })
hi("ModeMsg", { fg = p.fg2 })

hi("NonText", { fg = p.bg3 })
hi("Whitespace", { fg = p.bg3 })
hi("SpecialKey", { fg = p.bg3 })
hi("EndOfBuffer", { fg = p.bg1 })
hi("Conceal", { fg = p.muted })

hi("SpellBad", { sp = p.red, undercurl = true })
hi("SpellCap", { sp = p.amber, undercurl = true })
hi("SpellRare", { sp = p.purple, undercurl = true })
hi("SpellLocal", { sp = p.teal, undercurl = true })

hi("DiffAdd", { fg = p.teal, bg = p.bg2 })
hi("DiffChange", { fg = p.amber, bg = p.bg2 })
hi("DiffDelete", { fg = p.red, bg = p.bg2 })
hi("DiffText", { fg = p.gold, bg = p.bg3, bold = true })

hi("QuickFixLine", { bg = p.bg2 })
hi("qfLineNr", { fg = p.amber })

---------------------------------------------------------------------------
-- Base syntax (fallback for non-treesitter langs)
---------------------------------------------------------------------------
hi("Comment", { fg = p.muted, italic = true })

hi("Constant", { fg = p.amber })
hi("String", { fg = p.mint })
hi("Character", { fg = p.mint })
hi("Number", { fg = p.gold })
hi("Boolean", { fg = p.gold, bold = true })
hi("Float", { fg = p.gold })

hi("Identifier", { fg = p.fg1 })
hi("Function", { fg = p.teal, bold = true })

hi("Statement", { fg = p.blue, bold = true })
hi("Conditional", { fg = p.blue, bold = true })
hi("Repeat", { fg = p.blue, bold = true })
hi("Label", { fg = p.blue })
hi("Operator", { fg = p.slate })
hi("Keyword", { fg = p.blue, bold = true })
hi("Exception", { fg = p.red, bold = true })

hi("PreProc", { fg = p.aqua })
hi("Include", { fg = p.aqua })
hi("Define", { fg = p.aqua })
hi("Macro", { fg = p.aqua })
hi("PreCondit", { fg = p.aqua })

hi("Type", { fg = p.ember })
hi("StorageClass", { fg = p.ember })
hi("Structure", { fg = p.ember })
hi("Typedef", { fg = p.ember })

hi("Special", { fg = p.amber })
hi("SpecialChar", { fg = p.amber })
hi("Tag", { fg = p.teal })
hi("Delimiter", { fg = p.fg2 })
hi("SpecialComment", { fg = p.muted, italic = true })
hi("Debug", { fg = p.red })

hi("Underlined", { underline = true })
hi("Ignore", { fg = p.muted })
hi("Error", { fg = p.red, bold = true })
hi("Todo", { fg = p.bg0, bg = p.amber, bold = true })

---------------------------------------------------------------------------
-- Diagnostics (built-in LSP)
---------------------------------------------------------------------------
hi("DiagnosticError", { fg = p.red })
hi("DiagnosticWarn", { fg = p.amber })
hi("DiagnosticInfo", { fg = p.blue })
hi("DiagnosticHint", { fg = p.teal })
hi("DiagnosticOk", { fg = p.mint })

hi("DiagnosticVirtualTextError", { fg = p.red, bg = p.bg2 })
hi("DiagnosticVirtualTextWarn", { fg = p.amber, bg = p.bg2 })
hi("DiagnosticVirtualTextInfo", { fg = p.blue, bg = p.bg2 })
hi("DiagnosticVirtualTextHint", { fg = p.teal, bg = p.bg2 })

hi("DiagnosticUnderlineError", { sp = p.red, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = p.amber, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = p.blue, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = p.teal, undercurl = true })

hi("DiagnosticFloatingError", { fg = p.red, bg = p.bg2 })
hi("DiagnosticFloatingWarn", { fg = p.amber, bg = p.bg2 })
hi("DiagnosticFloatingInfo", { fg = p.blue, bg = p.bg2 })
hi("DiagnosticFloatingHint", { fg = p.teal, bg = p.bg2 })

hi("DiagnosticSignError", { fg = p.red })
hi("DiagnosticSignWarn", { fg = p.amber })
hi("DiagnosticSignInfo", { fg = p.blue })
hi("DiagnosticSignHint", { fg = p.teal })

hi("LspReferenceText", { bg = p.bg3 })
hi("LspReferenceRead", { bg = p.bg3 })
hi("LspReferenceWrite", { bg = p.bg3, underline = true })
hi("LspCodeLens", { fg = p.muted, italic = true })
hi("LspSignatureActiveParameter", { fg = p.amber, bold = true })
hi("LspInlayHint", { fg = p.blue_dim, bg = p.bg2, italic = true })

---------------------------------------------------------------------------
-- Treesitter (full modern capture group set)
---------------------------------------------------------------------------
hi("@comment", { link = "Comment" })
hi("@comment.documentation", { fg = p.muted, italic = true })
hi("@comment.error", { fg = p.red, bold = true })
hi("@comment.warning", { fg = p.amber, bold = true })
hi("@comment.todo", { link = "Todo" })
hi("@comment.note", { fg = p.bg0, bg = p.teal, bold = true })

hi("@error", { link = "Error" })

hi("@punctuation.delimiter", { fg = p.fg2 })
hi("@punctuation.bracket", { fg = p.fg2 })
hi("@punctuation.special", { fg = p.amber })

hi("@constant", { fg = p.amber })
hi("@constant.builtin", { fg = p.amber, bold = true })
hi("@constant.macro", { fg = p.aqua })

hi("@string", { fg = p.mint })
hi("@string.documentation", { fg = p.mint, italic = true })
hi("@string.regexp", { fg = p.gold })
hi("@string.escape", { fg = p.amber, bold = true })
hi("@string.special", { fg = p.amber })
hi("@string.special.symbol", { fg = p.teal })
hi("@string.special.url", { fg = p.blue, underline = true })
hi("@string.special.path", { fg = p.teal, underline = true })

hi("@character", { fg = p.mint })
hi("@character.special", { fg = p.amber })

hi("@boolean", { link = "Boolean" })
hi("@number", { link = "Number" })
hi("@number.float", { link = "Float" })

hi("@function", { fg = p.teal, bold = true })
hi("@function.builtin", { fg = p.teal, bold = true, italic = true })
hi("@function.call", { fg = p.teal })
hi("@function.macro", { fg = p.aqua, bold = true })
hi("@function.method", { fg = p.teal })
hi("@function.method.call", { fg = p.teal })

hi("@constructor", { fg = p.ember, bold = true })

hi("@parameter", { fg = p.fg1, italic = true })
hi("@variable.parameter", { fg = p.fg1, italic = true })
hi("@variable.parameter.builtin", { fg = p.amber, italic = true })

hi("@keyword", { fg = p.blue, bold = true })
hi("@keyword.coroutine", { fg = p.blue, bold = true })
hi("@keyword.function", { fg = p.blue, bold = true })
hi("@keyword.operator", { fg = p.slate })
hi("@keyword.import", { fg = p.aqua })
hi("@keyword.storage", { fg = p.ember })
hi("@keyword.repeat", { fg = p.blue, bold = true })
hi("@keyword.return", { fg = p.blue, bold = true })
hi("@keyword.debug", { fg = p.red })
hi("@keyword.exception", { fg = p.red, bold = true })
hi("@keyword.conditional", { fg = p.blue, bold = true })
hi("@keyword.conditional.ternary", { fg = p.slate })
hi("@keyword.directive", { fg = p.aqua })
hi("@keyword.directive.define", { fg = p.aqua })
hi("@keyword.modifier", { fg = p.ember })

hi("@conditional", { link = "@keyword.conditional" })
hi("@repeat", { link = "@keyword.repeat" })
hi("@label", { fg = p.blue })
hi("@include", { link = "@keyword.import" })
hi("@exception", { link = "@keyword.exception" })

hi("@operator", { fg = p.slate })

hi("@variable", { fg = p.fg1 })
hi("@variable.builtin", { fg = p.amber, italic = true })
hi("@variable.member", { fg = p.aqua })
hi("@variable.member.protected", { fg = p.aqua })

hi("@property", { fg = p.aqua })

hi("@type", { fg = p.ember })
hi("@type.builtin", { fg = p.ember, italic = true })
hi("@type.definition", { fg = p.ember, bold = true })
hi("@type.qualifier", { fg = p.blue })

hi("@attribute", { fg = p.amber })
hi("@attribute.builtin", { fg = p.amber, italic = true })

hi("@field", { fg = p.aqua })

hi("@namespace", { fg = p.slate, italic = true })
hi("@module", { fg = p.slate, italic = true })
hi("@module.builtin", { fg = p.slate, bold = true, italic = true })

hi("@symbol", { fg = p.teal })

hi("@text", { fg = p.fg1 })
hi("@text.strong", { bold = true })
hi("@text.emphasis", { italic = true })
hi("@text.underline", { underline = true })
hi("@text.strike", { strikethrough = true })
hi("@text.title", { fg = p.amber, bold = true })
hi("@text.literal", { fg = p.mint })
hi("@text.uri", { fg = p.blue, underline = true })
hi("@text.reference", { fg = p.teal })
hi("@text.todo", { link = "Todo" })
hi("@text.note", { fg = p.bg0, bg = p.teal, bold = true })
hi("@text.warning", { fg = p.bg0, bg = p.amber, bold = true })
hi("@text.danger", { fg = p.bg0, bg = p.red, bold = true })
hi("@text.diff.add", { fg = p.teal })
hi("@text.diff.delete", { fg = p.red })

hi("@markup.strong", { bold = true })
hi("@markup.italic", { italic = true })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.underline", { underline = true })
hi("@markup.heading", { fg = p.amber, bold = true })
hi("@markup.heading.1", { fg = p.amber, bold = true })
hi("@markup.heading.2", { fg = p.gold, bold = true })
hi("@markup.heading.3", { fg = p.ember, bold = true })
hi("@markup.heading.4", { fg = p.teal, bold = true })
hi("@markup.heading.5", { fg = p.aqua, bold = true })
hi("@markup.heading.6", { fg = p.blue, bold = true })
hi("@markup.quote", { fg = p.muted, italic = true })
hi("@markup.math", { fg = p.gold })
hi("@markup.link", { fg = p.teal })
hi("@markup.link.label", { fg = p.teal, underline = true })
hi("@markup.link.url", { fg = p.blue, underline = true })
hi("@markup.raw", { fg = p.mint })
hi("@markup.raw.block", { fg = p.mint, bg = p.bg2 })
hi("@markup.list", { fg = p.amber })
hi("@markup.list.checked", { fg = p.teal })
hi("@markup.list.unchecked", { fg = p.muted })

hi("@tag", { fg = p.blue })
hi("@tag.attribute", { fg = p.aqua, italic = true })
hi("@tag.delimiter", { fg = p.fg2 })

hi("@diff.plus", { fg = p.teal })
hi("@diff.minus", { fg = p.red })
hi("@diff.delta", { fg = p.amber })

hi("@spell", { fg = p.none })
hi("@nospell", { fg = p.none })

-- Legacy TSXxx aliases (older treesitter installs / some plugins)
hi("TSComment", { link = "@comment" })
hi("TSString", { link = "@string" })
hi("TSFunction", { link = "@function" })
hi("TSFuncBuiltin", { link = "@function.builtin" })
hi("TSKeyword", { link = "@keyword" })
hi("TSType", { link = "@type" })
hi("TSVariable", { link = "@variable" })
hi("TSVariableBuiltin", { link = "@variable.builtin" })
hi("TSConstant", { link = "@constant" })
hi("TSConstBuiltin", { link = "@constant.builtin" })
hi("TSProperty", { link = "@property" })
hi("TSField", { link = "@field" })
hi("TSTag", { link = "@tag" })
hi("TSTagAttribute", { link = "@tag.attribute" })
hi("TSPunctDelimiter", { link = "@punctuation.delimiter" })
hi("TSPunctBracket", { link = "@punctuation.bracket" })
hi("TSOperator", { link = "@operator" })
hi("TSNamespace", { link = "@namespace" })
hi("TSParameter", { link = "@parameter" })
hi("TSConstructor", { link = "@constructor" })
hi("TSLabel", { link = "@label" })
hi("TSURI", { link = "@text.uri" })
hi("TSTitle", { link = "@text.title" })
hi("TSEmphasis", { link = "@text.emphasis" })
hi("TSStrong", { link = "@text.strong" })

---------------------------------------------------------------------------
-- Git / gitsigns
---------------------------------------------------------------------------
hi("GitSignsAdd", { fg = p.teal })
hi("GitSignsChange", { fg = p.amber })
hi("GitSignsDelete", { fg = p.red })
hi("GitSignsAddNr", { fg = p.teal })
hi("GitSignsChangeNr", { fg = p.amber })
hi("GitSignsDeleteNr", { fg = p.red })

hi("diffAdded", { fg = p.teal })
hi("diffRemoved", { fg = p.red })
hi("diffChanged", { fg = p.amber })
hi("diffFile", { fg = p.blue, bold = true })
hi("diffLine", { fg = p.muted })
hi("diffIndexLine", { fg = p.aqua })

---------------------------------------------------------------------------
-- Telescope
---------------------------------------------------------------------------
hi("TelescopeNormal", { fg = p.fg1, bg = p.bg2 })
hi("TelescopeBorder", { fg = p.blue_dim, bg = p.bg2 })
hi("TelescopePromptNormal", { fg = p.fg1, bg = p.bg3 })
hi("TelescopePromptBorder", { fg = p.blue_dim, bg = p.bg3 })
hi("TelescopePromptPrefix", { fg = p.amber })
hi("TelescopeSelection", { bg = p.bg3, fg = p.amber, bold = true })
hi("TelescopeMatching", { fg = p.teal, bold = true })
hi("TelescopeTitle", { fg = p.bg0, bg = p.amber, bold = true })

---------------------------------------------------------------------------
-- nvim-cmp / blink.cmp
---------------------------------------------------------------------------
hi("CmpItemAbbr", { fg = p.fg1 })
hi("CmpItemAbbrMatch", { fg = p.teal, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = p.teal, bold = true })
hi("CmpItemAbbrDeprecated", { fg = p.muted, strikethrough = true })
hi("CmpItemKind", { fg = p.aqua })
hi("CmpItemMenu", { fg = p.muted, italic = true })

---------------------------------------------------------------------------
-- WhichKey
---------------------------------------------------------------------------
hi("WhichKey", { fg = p.teal, bold = true })
hi("WhichKeyGroup", { fg = p.blue })
hi("WhichKeyDesc", { fg = p.fg1 })
hi("WhichKeySeparator", { fg = p.muted })
hi("WhichKeyFloat", { bg = p.bg2 })

---------------------------------------------------------------------------
-- Terminal colours
---------------------------------------------------------------------------
vim.g.terminal_color_0 = p.bg_alt
vim.g.terminal_color_1 = p.red
vim.g.terminal_color_2 = p.teal
vim.g.terminal_color_3 = p.amber
vim.g.terminal_color_4 = p.blue
vim.g.terminal_color_5 = p.purple
vim.g.terminal_color_6 = p.aqua
vim.g.terminal_color_7 = p.fg1
vim.g.terminal_color_8 = p.muted
vim.g.terminal_color_9 = p.red
vim.g.terminal_color_10 = p.mint
vim.g.terminal_color_11 = p.gold
vim.g.terminal_color_12 = p.slate
vim.g.terminal_color_13 = p.purple
vim.g.terminal_color_14 = p.aqua
vim.g.terminal_color_15 = p.fg0
