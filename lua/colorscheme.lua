-- THEME --
local hl = vim.api.nvim_set_hl

vim.pack.add({
	"https://www.github.com/gbprod/nord.nvim",
})

vim.cmd.colorscheme("nord")

-- vim.cmd("hi StatusLine guibg=NONE")
-- vim.cmd.colorscheme("habamax")
-- hl(0, "Normal", { bg = "none" })
-- hl(0, "NormalNC", { bg = "none" })
-- hl(0, "EndOfBuffer", { bg = "none" })
