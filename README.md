# Everman.nvim

Everman is a Neovim colorscheme based on
[Everforest.nvim](https://github.com/neanias/everforest-nvim)'s medium palette.

## Variants

| Colorscheme | Dark palette |
| --- | --- |
| `everman` | Dark green-gray (`#1f2624`) with warm beige text |
| `everman-forest` | Original Everforest medium palette |
| `everman-dracula` | [Dracula](https://draculatheme.com/contribute) with Everman highlights |

All three use the same sage palette when `background=light`. To switch
variants, run `:colorscheme` followed by the name from the table.

## Installation

These examples load `everman`. Replace the colorscheme name to use another variant.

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

Run `:PlugInstall`, then `:colorscheme everman`.

## Configuration

Setup is optional. To change the defaults, call `require("everman").setup()`
before loading the colorscheme (inside `config` for lazy.nvim).

| Option | Default | What it controls |
| --- | --- | --- |
| `transparent_background_level` | `0` | `0`: opaque, `1`: transparent, `2`: more UI transparency |
| `italics` | `false` | Italics for keywords and related groups; parameters are already italic |
| `disable_italic_comments` | `false` | Set to `true` for non-italic comments |
| `sign_column_background` | `"none"` | `"grey"` shades signs and folds; `"linenr"` includes line numbers |
| `ui_contrast` | `"low"` | `"high"` makes line numbers and related UI more distinct |
| `dim_inactive_windows` | `false` | Dim inactive windows |
| `diagnostic_text_highlight` | `false` | Shade diagnostic text |
| `diagnostic_virtual_text` | `"coloured"` | Use `"grey"` for muted inline diagnostics |
| `diagnostic_line_highlight` | `false` | Shade diagnostic lines in supported integrations |
| `spell_foreground` | `false` | Color misspelled text as well as its undercurl |
| `show_eob` | `true` | Show end-of-buffer markers |
| `float_style` | `"bright"` | Also accepts `"dim"` or `"blend"`; a border helps distinguish blended floats |
| `inlay_hints_background` | `"none"` | Use `"dimmed"` to shade inlay hints |

### Override colors and highlights

The optional `colours_override` hook edits the palette before highlights are
built. Use `on_highlights` to edit individual groups using the resulting palette.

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

See [the palette](lua/everman/colours.lua) for color keys, use `:Inspect` to find
a highlight group, or run `:help everman.nvim` for more on setup.

## Highlighting and integrations

- Constants, macros, enum members, numbers, and booleans use the palette's blue
  role. Parameters are purple and italic. Fields, properties, and delimiters
  use the normal foreground.
- Diffview Plus uses a muted highlight for changes, Neogit has stronger inline
  diff contrast, and CodeDiff uses softer inline highlights.
- Lualine has a matching theme for each variant. Set `options.theme = "auto"`
  to follow the active colorscheme.

## License

[MIT](LICENSE).
