-- Palette for the `syria` colorscheme.
--
-- Brand anchors (OKLCH hue groups):
--   Forest        #428177  #054239  #002623   (H ~ 183-190)
--   Golden Wheat  #edebe0  #b9a779  #988561   (H ~ 87-96)
--   Deep Umber    #6b1f2a  #4a151e  #260f14   (H ~ 18-21)
--   Charcoal      #ffffff  #3d3a3b  #161616
--
-- The dark variant uses: Forest `#002623` as the canvas,
-- champagne `#f4f1ea` as text, Golden Wheat `#e2c07d` as the highlight,
-- and Deep Umber / Forest / Wheat derivatives for syntax.

local M = {}

M.dark = {
  -- surfaces
  bg = "#002623",
  bg_dim = "#012824",
  bg_float = "#133d38",
  bg_sidebar = "#133d38",
  bg_raised = "#224c45",
  bg_hover = "#3a615a",
  bg_cursorline = "#06302b",
  bg_visual = "#2f5851",
  shadow = "#000f0d",

  -- content
  fg = "#f4f1ea",
  fg_dim = "#c0b6a4",
  fg_subtle = "#7a725e",
  comment = "#9a917b",

  -- lines
  border = "#224c45",
  border_strong = "#3a615a",
  whitespace = "#2f5a52",

  -- brand accents used for UI states
  accent = "#e2c07d",
  accent_hover = "#f0d79a",
  accent_bg = "#e2c07d",
  accent_bg_hover = "#f0d79a",
  accent_fg = "#002623",
  on_bright = "#002623",
  teal = "#428177",

  -- syntactic colours
  keyword = "#e07787",
  operator = "#c98694",
  string = "#9bc9c1",
  string_special = "#7fd0bb",
  regexp = "#b9a779",
  constant = "#e2c07d",
  number = "#e2c07d",
  boolean = "#f0d79a",
  function_builtin = "#54bbe2",
  function_call = "#7ad4f8",
  type = "#d6cead",
  parameter = "#b9a779",
  property = "#9bc9c1",
  builtin = "#7ad4f8",
  special = "#7ad4f8",
  tag = "#e07787",
  attribute = "#e2c07d",
  punctuation = "#c0b6a4",

  -- diagnostics
  error = "#e07787",
  warn = "#e2c07d",
  info = "#54bbe2",
  hint = "#4fb39a",
  ok = "#4fb39a",

  -- diffs
  diff_add = "#0d3a33",
  diff_change = "#233c46",
  diff_delete = "#3a1820",
  diff_text = "#3b3320",
  diff_add_inline = "#175448",
  diff_delete_inline = "#5c202b",
}

M.light = {
  -- surfaces
  bg = "#f4f1ea",
  bg_dim = "#e9e5da",
  bg_float = "#ffffff",
  bg_sidebar = "#ffffff",
  bg_raised = "#e9e5da",
  bg_hover = "#d5d0c2",
  bg_cursorline = "#efece3",
  bg_visual = "#e6d8bb",
  shadow = "#002924",

  -- content
  fg = "#002924",
  fg_dim = "#6a6456",
  fg_subtle = "#8a8579",
  comment = "#6a6456",

  -- lines
  border = "#d5d0c2",
  border_strong = "#b3ad9c",
  whitespace = "#cfc9b9",

  -- brand accents used for UI states
  accent = "#7c6326",
  accent_hover = "#5f543c",
  accent_bg = "#e2c07d",
  accent_bg_hover = "#f0d79a",
  accent_fg = "#002623",
  on_bright = "#f4f1ea",
  teal = "#428177",

  -- syntactic colours
  keyword = "#ab2442",
  operator = "#8a2f45",
  string = "#0e695f",
  string_special = "#03574e",
  regexp = "#7c6326",
  constant = "#7c6326",
  number = "#7c6326",
  boolean = "#5f543c",
  function_builtin = "#00658f",
  function_call = "#00476d",
  type = "#6d5f40",
  parameter = "#5f543c",
  property = "#0e695f",
  builtin = "#005f8a",
  special = "#005f8a",
  tag = "#ab2442",
  attribute = "#7c6326",
  punctuation = "#6a6456",

  -- diagnostics
  error = "#ab2442",
  warn = "#7c6326",
  info = "#00658f",
  hint = "#0e695f",
  ok = "#0e695f",

  -- diffs
  diff_add = "#d9ebe5",
  diff_change = "#dbe7ee",
  diff_delete = "#f6dde0",
  diff_text = "#f3e6c8",
  diff_add_inline = "#b9ddd1",
  diff_delete_inline = "#eec3c9",
}

M.terminal = {
  dark = {
    "#133d38",
    "#e07787",
    "#4fb39a",
    "#e2c07d",
    "#54bbe2",
    "#c98694",
    "#7fd0bb",
    "#f4f1ea",
    "#7a725e",
    "#eda3ae",
    "#7fd0bb",
    "#f0d79a",
    "#7ad4f8",
    "#e3b6c0",
    "#9bc9c1",
    "#ffffff",
  },
  light = {
    "#002924",
    "#ab2442",
    "#0e695f",
    "#8a6a24",
    "#00658f",
    "#8a2f45",
    "#428177",
    "#e9e5da",
    "#6a6456",
    "#ab2442",
    "#03574e",
    "#988561",
    "#0078b2",
    "#6b1f2a",
    "#0e695f",
    "#002924",
  },
}

return M
