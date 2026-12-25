local palette = require("syria.palette")

local M = {}

--- Build a lualine theme from the syria palette.
---@param style "dark"|"light"
---@return table
function M.build(style)
  local c = palette[style] or palette.dark

  local function modes(bg, fg)
    return {
      a = { fg = fg or c.on_bright, bg = bg, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_float },
      c = { fg = c.fg_dim, bg = c.bg_sidebar },
    }
  end

  return {
    normal = modes(c.accent_bg, c.accent_fg),
    insert = modes(c.ok),
    visual = modes(c.keyword),
    replace = modes(c.error),
    command = modes(c.warn),
    terminal = modes(c.info),
    inactive = {
      a = { fg = c.fg_subtle, bg = c.bg_dim, gui = "bold" },
      b = { fg = c.fg_subtle, bg = c.bg_dim },
      c = { fg = c.fg_subtle, bg = c.bg_dim },
    },
  }
end

return M
