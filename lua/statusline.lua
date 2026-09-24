-- internal state for toggles
local state = {
	show_path = true,
	show_branch = true,
	show_diag = true,
}

-- config for placeholders + highlighting
local config = {
	icons = {
		path_hidden = "",
		branch_hidden = "",
		diag_hidden = "",
	},
	placeholder_hl = "StatusLineDim",
	diag_labels = { " ", " ", " ", " " },
	diag_hls = { "DiagnosticError", "DiagnosticWarn", "DiagnosticInfo", "DiagnosticHint" },
}

-- helper to wrap text in a statusline highlight group
local function hl(group, text)
	return string.format("%%#%s#%s%%*", group, text)
end

-- create and link the highlight group(s)
vim.api.nvim_set_hl(0, config.placeholder_hl, {}) -- create if missing
vim.api.nvim_set_hl(0, config.placeholder_hl, { link = "Comment" })

local function filepath()
	local fpath = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.:h")
	if fpath == "" or fpath == "." then
		return ""
	end
	if state.show_path then
		return string.format("%%<%s/", fpath)
	end
	return hl(config.placeholder_hl, config.icons.path_hidden .. "/")
end

local function git()
	local git_info = vim.b.gitsigns_status_dict
	if not git_info or git_info.head == "" then
		return ""
	end
	local head = git_info.head
	local added = git_info.added and (" +" .. git_info.added) or ""
	local changed = git_info.changed and (" ~" .. git_info.changed) or ""
	local removed = git_info.removed and (" -" .. git_info.removed) or ""
	if git_info.added == 0 then
		added = ""
	end
	if git_info.changed == 0 then
		changed = ""
	end
	if git_info.removed == 0 then
		removed = ""
	end
	if not state.show_branch then
		head = hl(config.placeholder_hl, config.icons.branch_hidden)
	end
	return table.concat({
		"[ ",
		head,
		added,
		changed,
		removed,
		"]",
	})
end

-- diagnostics, using vim.diagnostic.count keyed 1..4 = Error/Warn/Info/Hint
local function diagnostics()
	if not state.show_diag then
		return hl(config.placeholder_hl, config.icons.diag_hidden) .. " "
	end
	local counts = vim.diagnostic.count(0) or {}
	local parts = {}
	for i = 1, 4 do
		if counts[i] and counts[i] > 0 then
			table.insert(parts, hl(config.diag_hls[i], config.diag_labels[i] .. counts[i]))
		end
	end
	return table.concat(parts, " ")
end

Statusline = {}

function Statusline.active()
	return table.concat({
		"[",
		filepath(),
		"%t] ",
		git(),
		"%=",
		diagnostics(),
		" %y [%P %l:%c]",
	})
end

function Statusline.inactive()
	return " %t"
end

function Statusline.toggle_path()
	state.show_path = not state.show_path
	vim.cmd("redrawstatus")
end

function Statusline.toggle_branch()
	state.show_branch = not state.show_branch
	vim.cmd("redrawstatus")
end

function Statusline.toggle_diag()
	state.show_diag = not state.show_diag
	vim.cmd("redrawstatus")
end

vim.keymap.set("n", "<leader>sp", function()
	Statusline.toggle_path()
end, { desc = "Toggle statusline path" })
vim.keymap.set("n", "<leader>sb", function()
	Statusline.toggle_branch()
end, { desc = "Toggle statusline git branch" })
vim.keymap.set("n", "<leader>sd", function()
	Statusline.toggle_diag()
end, { desc = "Toggle statusline diagnostics" })

local group = vim.api.nvim_create_augroup("Statusline", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
	group = group,
	desc = "Activate statusline on focus",
	callback = function()
		vim.opt_local.statusline = "%!v:lua.Statusline.active()"
	end,
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
	group = group,
	desc = "Deactivate statusline when unfocused",
	callback = function()
		vim.opt_local.statusline = "%!v:lua.Statusline.inactive()"
	end,
})

vim.api.nvim_create_autocmd("DiagnosticChanged", {
	group = group,
	desc = "Redraw statusline on diagnostic changes",
	callback = function()
		vim.cmd("redrawstatus!")
	end,
})
