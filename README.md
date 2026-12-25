# syria

A forest-and-wheat colorscheme for Neovim, built from the [Syrian ID brand](https://syrian.zone/syid) palette.

## Palette

Anchors:

| Family       | Colors                        |
| ------------ | ----------------------------- |
| Forest       | `#428177` `#054239` `#002623` |
| Golden Wheat | `#edebe0` `#b9a779` `#988561` |
| Deep Umber   | `#6b1f2a` `#4a151e` `#260f14` |
| Charcoal     | `#ffffff` `#3d3a3b` `#161616` |

The dark variant uses: Forest `#002623` as the
canvas, champagne `#f4f1ea` as text, Golden Wheat `#e2c07d` as the highlight,
and Deep Umber / Forest / Wheat derivatives for syntax.

### Syntax roles

| Role                         | Dark                  | Light                 |
| ---------------------------- | --------------------- | --------------------- |
| Background                   | `#002623`             | `#f4f1ea`             |
| Foreground                   | `#f4f1ea`             | `#002924`             |
| Comments (italic)            | `#9a917b`             | `#6a6456`             |
| Keywords / statements        | `#e07787`             | `#ab2442`             |
| Operators                    | `#c98694`             | `#8a2f45`             |
| Strings                      | `#9bc9c1`             | `#0e695f`             |
| Escapes / special chars      | `#7fd0bb`             | `#03574e`             |
| Constants / numbers          | `#e2c07d`             | `#7c6326`             |
| Booleans                     | `#f0d79a`             | `#5f543c`             |
| Functions (builtins / calls) | `#54bbe2` / `#7ad4f8` | `#00658f` / `#00476d` |
| Types                        | `#d6cead`             | `#6d5f40`             |
| Parameters                   | `#b9a779`             | `#5f543c`             |
| Properties / fields          | `#9bc9c1`             | `#0e695f`             |
| Errors                       | `#e07787`             | `#ab2442`             |
| Warnings                     | `#e2c07d`             | `#7c6326`             |
| Info                         | `#54bbe2`             | `#00658f`             |
| Hints / success              | `#4fb39a`             | `#0e695f`             |

## Install (lazy.nvim / LazyVim)

```lua
{
  dir = "~/vim-syria",
  name = "syria",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("syria").setup(opts)
    vim.cmd.colorscheme("syria")
  end,
}
```

Then point LazyVim at it:

```lua
{
  "LazyVim/LazyVim",
  opts = {
    colorscheme = "syria",
  },
}
```

For the light variant use `vim.cmd.colorscheme("syria-light")` or
`opts = { style = "light" }`. `:colorscheme syria-light` also works directly.

### Lualine

The theme is bundled; lualine resolves `syria` / `syria-light` automatically:

```lua
{
  "nvim-lualine/lualine.nvim",
  opts = {
    options = {
      theme = "syria", -- or "syria-light"
    },
  },
}
```

## Options

```lua
require("syria").setup({
  style = "dark",           -- "dark" | "light"
  transparent = false,      -- disable Normal/NormalNC background
  dim_inactive = true,      -- use bg_dim for unfocused windows
  italic_comments = true,
  italic_keywords = false,
  terminal_colors = true,   -- sets vim.g.terminal_color_0..15
  overrides = nil,          -- table or function(palette) -> { Group = spec }
  on_highlight = nil,       -- function(highlights, palette) after apply
})
```

Example override with a function:

```lua
require("syria").setup({
  overrides = function(c)
    return {
      Comment = { fg = c.fg_subtle, italic = true },
      LineNr = { fg = c.teal },
    }
  end,
})
```

## Coverage

- Core Vim syntax, diagnostics, diffs, spell, terminal colors
- Treesitter captures and LSP semantic token fallbacks
- LSP references, inlay hints, code lens, signature help
- telescope, neo-tree, nvim-tree, oil, mini.files
- gitsigns, mini.diff, bufferline, lualine
- nvim-cmp, blink.cmp
- snacks (picker, dashboard, notifier, indentscope), noice, which-key, nvim-notify
- lazy.nvim, mason, trouble, todo-comments, dap/dap-ui, neotest
- flash, leap, illuminate, indent-blankline, mini.nvim modules, aerial, fidget, persistence

## Files

```
colors/syria.vim                   dark entry point
colors/syria-light.vim             light entry point
lua/syria/init.lua                 setup/load API
lua/syria/palette.lua              dark, light palettes + terminal colors
lua/syria/groups.lua               highlight group definitions
lua/syria/lualine.lua              lualine theme builder
lua/lualine/themes/syria.lua       lualine dark theme
lua/lualine/themes/syria-light.lua lualine light theme
```
