# Everman.nvim

Everman is a Neovim colorscheme based on the medium palette of
[Everforest.nvim](https://github.com/neanias/everforest-nvim).

## What changed

- `everman` uses a darker green-gray background (`#1f2624`) and warm beige text.
  `everman-forest` keeps the original medium palette. Both share the original
  light palette and use Neovim's `background` setting.
- Constants, macros, enum members, numbers, and booleans are blue. Function
  parameters are purple and italic; fields, properties, and delimiters use the
  normal foreground.
- Diffview Plus uses muted blue for changes, Neogit has stronger inline diff
  contrast, and CodeDiff uses softer inline highlights. Both variants have a
  matching Lualine theme.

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

Run `:PlugInstall`, then use `:colorscheme everman` (or `:colorscheme everman-forest`).

For Lualine, use `options.theme = "auto"` to follow the active variant. See
`:help everman.nvim` for customization.

## License

[MIT](LICENSE).
