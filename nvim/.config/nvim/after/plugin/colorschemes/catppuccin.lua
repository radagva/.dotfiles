local github = require("config.utils").github
local highlights = require("config.utils").highlights

vim.pack.add({ github("catppuccin/nvim") })

require("catppuccin").setup({
  flavour = "mocha",
  -- Hide the visible split line between the snacks explorer and the editor
  custom_highlights = function(colors)
    return  {
      StatusLine = { bg = "none" },
      StatusLineNC = { bg = "none" },
      WinSeparator = { fg = colors.base, bg = colors.base },
    }
  end,
})
