# Everman.nvim

Everman is a Neovim colorscheme based on the medium palette of
[Everforest.nvim](https://github.com/neanias/everforest-nvim).

## What changed

- `everman` uses a darker green-gray background (`#1f2624`) and warm beige text.
  `everman-forest` keeps the original medium dark palette. `everman-dracula`
  uses the [Dracula](https://draculatheme.com/contribute) dark palette with
  Everman's highlighting. All variants use the shared sage palette when
  Neovim's `background` is `light`.
- Constants, macros, enum members, numbers, and booleans are blue. Function
  parameters are purple and italic; fields, properties, and delimiters use the
  normal foreground.
- Diffview Plus uses muted blue for changes, Neogit has stronger inline diff
  contrast, and CodeDiff uses softer inline highlights. All variants have a
  matching Lualine theme.

### Everman Dracula

![Everman Dracula desktop preview in Omarchy](assets/everman-dracula.jpg)

Wallpaper: [The Death of Socrates](https://commons.wikimedia.org/wiki/File:The_Death_of_Socrates_MET_DT40.jpg) by Jacques-Louis David.

## Installation

### lazy.nvim

```lua
{
  "KaravellasYiannis/everman.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("everman")
  end,
}
```

### vim.pack (Neovim 0.12+)

```lua
vim.pack.add({ "https://github.com/KaravellasYiannis/everman.nvim" })
vim.cmd.colorscheme("everman")
```

### vim-plug

```vim
call plug#begin()
Plug 'KaravellasYiannis/everman.nvim'
call plug#end()
```

Run `:PlugInstall`, then use `:colorscheme everman`, `:colorscheme everman-forest`,
or `:colorscheme everman-dracula`.

For Lualine, use `options.theme = "auto"` to follow the active variant. See
`:help everman.nvim` for customization.

## Configuration

Setup is optional. To override a setting, pass it to `require("everman").setup()`
before loading the colorscheme. In the lazy.nvim example, put the setup call
inside `config`, before `vim.cmd.colorscheme()`. Omitted settings keep their defaults.

```lua
require("everman").setup({
  transparent_background_level = 0, -- 0: opaque, 1: transparent, 2: include more UI
  italics = false, -- Optional italics for keywords; parameters are already italic
  disable_italic_comments = false, -- Set to true for non-italic comments
  sign_column_background = "none", -- "grey": shade signs/folds; "linenr": include line numbers
  ui_contrast = "low", -- "high" makes line numbers and related UI more distinct
  dim_inactive_windows = false,
  diagnostic_text_highlight = false, -- Shade diagnostic text
  diagnostic_virtual_text = "coloured", -- Use "grey" for muted inline diagnostics
  diagnostic_line_highlight = false, -- Shade lines in supported integrations
  spell_foreground = false, -- Color misspelled text as well as its undercurl
  show_eob = true, -- Set to false to hide end-of-buffer markers
  float_style = "bright", -- "dim" or "blend"; a border helps distinguish blended floats
  inlay_hints_background = "none", -- Use "dimmed" to shade inlay hints
  colours_override = function(palette) end, -- Edit the palette before groups are built
  on_highlights = function(groups, palette) end, -- Edit individual highlight groups
})
vim.cmd.colorscheme("everman")
```

### Override colors and highlights

Use `colours_override` to update every group that uses a palette color. Use
`on_highlights` when you only want to change a specific group. The second hook
receives the palette after the first hook runs.

```lua
require("everman").setup({
  ui_contrast = "high",
  colours_override = function(palette)
    palette.blue = vim.o.background == "light" and "#23536c" or "#89bdb6"
  end,
  on_highlights = function(groups, palette)
    groups.Comment = { fg = palette.grey2, italic = false }
  end,
})
vim.cmd.colorscheme("everman")
```

See [the palette](lua/everman/colours.lua) for color keys and use `:Inspect` on
text in Neovim to find its highlight group.

## License

[MIT](LICENSE).
