local function attached_over_ssh()
  if vim.env.TMUX then
    local out = vim.system({ "tmux", "show-environment", "SSH_CONNECTION" }, { text = true }):wait().stdout or ""
    return out:match("^SSH_CONNECTION=") ~= nil
  end
  return vim.env.SSH_CONNECTION ~= nil
end

local function use_matugen_palette()
  return vim.fn.executable("matugen") == 1 or attached_over_ssh()
end

return {
  {
    "folke/tokyonight.nvim",
    opts = {
      on_colors = function(c)
        local path = vim.fn.stdpath("data") .. "/matugen-palette.lua"
        if vim.uv.fs_stat(path) and use_matugen_palette() then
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
