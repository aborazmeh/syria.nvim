local palette = require("syria.palette")
local groups = require("syria.groups")

local M = {}

M.defaults = {
  -- "dark" (Forest night) or "light" (Golden Wheat day)
  style = "dark",
  -- Disable Normal/NormalNC background
  transparent = false,
  -- Dim unfocused windows
  dim_inactive = true,
  italic_comments = true,
  italic_keywords = false,
  terminal_colors = true,
  -- table or function(palette) -> table of highlight overrides
  overrides = nil,
  -- function(highlights, palette) called after highlights are applied
  on_highlight = nil,
}

--- Store default options for subsequent `:colorscheme syria` calls.
---@param opts table?
function M.setup(opts)
  M.opts = vim.tbl_deep_extend("force", M.defaults, M.opts or {}, opts or {})
  return M
end

--- Apply the colorscheme.
---@param opts table? per-load overrides for defaults/setup options
---@return table palette resolved palette
function M.load(opts)
  opts = vim.tbl_deep_extend("force", M.defaults, M.opts or {}, opts or {})
  local style = opts.style == "light" and "light" or "dark"
  local c = palette[style]

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.background = style
  vim.o.termguicolors = true
  vim.g.colors_name = style == "light" and "syria-light" or "syria"

  local hl = groups.build(c, opts)
  for name, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  if opts.terminal_colors then
    for i, color in ipairs(palette.terminal[style]) do
      vim.g["terminal_color_" .. (i - 1)] = color
    end
  end

  if type(opts.on_highlight) == "function" then
    opts.on_highlight(hl, c)
  end

  return c
end

return M
