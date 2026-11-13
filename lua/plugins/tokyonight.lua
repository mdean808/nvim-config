return {
  {
    "folke/tokyonight.nvim",
    opts = {
      on_colors = function(c)
        local path = vim.fn.stdpath("data") .. "/matugen-palette.lua"
        if vim.uv.fs_stat(path) then
          for name, value in pairs(dofile(path)) do
            c[name] = value
          end
        end
      end,
      on_highlights = function(hl, c)
        local blend_bg = require("tokyonight.util").blend_bg
        hl.DiffAdd = { bg = blend_bg(c.git.add, 0.3) }
        hl.DiffDelete = { bg = blend_bg(c.git.delete, 0.3) }
        hl.WinSeparator = { fg = c.bg_highlight }
        hl.ColorfulWinSep = { fg = c.blue }
      end,
    },
  },
}
