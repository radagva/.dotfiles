require("mini.icons").setup()

require("fidget").setup({
	notification = { window = { winblend = 0 } },
})

require("which-key").setup({ preset = "modern" })
require("showkeys").setup({ timeout = 1, maxkeys = 5 })

vim.cmd.colorscheme("mochalate")
