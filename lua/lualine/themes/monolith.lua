local c = {
	bg = "#1e1f22",
	bg_subtle = "#222327",
	bg_raised = "#2a2b30",
	bg_visual = "#33425a",
	fg_dim = "#474747",
	fg_mute = "#6c6c6c",
	fg_base = "#c0c0c0",
	fg_bright = "#e8e8e8",
	keyword = "#7C9CBF",
	string = "#a3be8c",
	red = "#8c6666",
}

local function mode(a_bg, a_fg)
	return {
		a = { fg = a_fg or c.bg, bg = a_bg, bold = true },
		b = { fg = c.fg_base, bg = c.bg_raised },
		c = { fg = c.fg_mute, bg = c.bg_subtle },
	}
end

return {
	normal = mode(c.keyword),
	insert = mode(c.string),
	visual = mode(c.bg_visual, c.fg_bright),
	replace = mode(c.red),
	command = mode(c.fg_base),
	terminal = mode(c.string),
	inactive = {
		a = { fg = c.fg_dim, bg = c.bg_subtle },
		b = { fg = c.fg_dim, bg = c.bg_subtle },
		c = { fg = c.fg_dim, bg = c.bg_subtle },
	},
}
