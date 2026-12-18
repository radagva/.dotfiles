local github = require("config.utils").github
local highlights = require("config.utils").highlights

vim.pack.add({ github("code-2026-theme/nvim", { name = "code-2026" }) })

require("code-2026").setup({
	transparent = true,
	background = "dark",
	styles = {
		comments = { italic = true },
		keywords = { italic = true },
		floats = "transparent",
	},
	on_highlights = function(hl, colors)
		highlights(hl, colors, {
			NormalFloat = { fg = colors.fg },
			FloatBorder = { fg = colors.border_alt },
			FloatTitle = { fg = colors.fg_alt, bold = true },
			Pmenu = { fg = colors.fg },
			PmenuThumb = { bg = colors.fg_muted },
			StatusLine = { fg = colors.fg_dim },
			BlinkCmpMenuBorder = { fg = colors.border_alt },
			LspInlayHint = { fg = colors.fg_muted, bg = "none" },
      ["@lsp.type.method.dart"] = { bold = true }
		})
	end,
})
