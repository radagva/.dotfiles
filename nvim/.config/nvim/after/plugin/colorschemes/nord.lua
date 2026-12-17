local gh = require("config.utils").github
local highlights = require("config.utils").highlights

vim.pack.add({ gh("shaunsingh/nord.nvim") })

vim.g.nord_contrast = true
vim.g.nord_borders = false
vim.g.nord_disable_background = true

local function apply_nord_highlights()
	local hl_groups = highlights({}, nil, {})

	for group, opts in pairs(hl_groups) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "nord",
	group = vim.api.nvim_create_augroup("NordCustomHighlights", { clear = true }),
	callback = apply_nord_highlights,
})

vim.cmd.colorscheme("nord")
