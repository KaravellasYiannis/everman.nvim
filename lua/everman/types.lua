---@class Everman
---@field config Everman.Config
---@field setup fun(opts: Everman.SetupOptions?)
---@field load fun(name: Everman.Variant?)

---@alias Everman.Variant "everman" | "everman-forest" | "everman-dracula"

---@class Everman.Config
---@field transparent_background_level 0 | 1 | 2
---@field italics boolean
---@field disable_italic_comments boolean
---@field sign_column_background "none" | "grey" | "linenr"
---@field ui_contrast "low" | "high"
---@field dim_inactive_windows boolean
---@field diagnostic_text_highlight boolean
---@field diagnostic_virtual_text "coloured" | "grey"
---@field diagnostic_line_highlight boolean
---@field spell_foreground boolean
---@field show_eob boolean
---@field float_style "bright" | "dim" | "blend"
---@field inlay_hints_background "none" | "dimmed"
---@field on_highlights fun(highlight_groups: Everman.Highlights, palette: Everman.Palette)
---@field colours_override fun(palette: Everman.Palette)

---@class Everman.SetupOptions
---@field transparent_background_level? 0 | 1 | 2
---@field italics? boolean
---@field disable_italic_comments? boolean
---@field sign_column_background? "none" | "grey" | "linenr"
---@field ui_contrast? "low" | "high"
---@field dim_inactive_windows? boolean
---@field diagnostic_text_highlight? boolean
---@field diagnostic_virtual_text? "coloured" | "grey"
---@field diagnostic_line_highlight? boolean
---@field spell_foreground? boolean
---@field show_eob? boolean
---@field float_style? "bright" | "dim" | "blend"
---@field inlay_hints_background? "none" | "dimmed"
---@field on_highlights? fun(highlight_groups: Everman.Highlights, palette: Everman.Palette)
---@field colours_override? fun(palette: Everman.Palette)

---@class Everman.PaletteBackground
---@field bg_dim string
---@field bg0 string
---@field bg1 string
---@field bg2 string
---@field bg3 string
---@field bg4 string
---@field bg5 string
---@field bg_visual string
---@field bg_red string
---@field bg_green string
---@field bg_blue string
---@field bg_yellow string
---@field bg_purple string

---@class Everman.PaletteBase
---@field fg string
---@field red string
---@field orange string
---@field yellow string
---@field green string
---@field aqua string
---@field blue string
---@field purple string
---@field grey0 string
---@field grey1 string
---@field grey2 string
---@field statusline1 string
---@field statusline2 string
---@field statusline3 string
---@field none string

---@class Everman.Palette: Everman.PaletteBase,Everman.PaletteBackground

---@alias Everman.Backgrounds "light" | "dark"
---@alias Everman.PaletteBackgrounds table<Everman.Backgrounds, Everman.PaletteBackground>

---@alias Everman.HighlightArgs "bold" | "underline" | "undercurl" | "underdouble" | "underdotted" | "underdashed" | "strikethrough" | "reverse" | "inverse" | "italic" | "standout" | "altfont" | "nocombine" | "NONE"

---@class Everman.Highlight
---@field fg string?
---@field bg string?
---@field style Everman.HighlightArgs[]?
---@field link string?

---@alias Everman.Highlights table<string, Everman.Highlight>

---@class Everman.Util
---@field generate_highlight fun(group: string, hl: Everman.Highlight)
---@field generate_highlights fun(syntax_entries: Everman.Highlights)
---@field load fun(generated_syntax: Everman.Highlights, name: Everman.Variant)

---@class Everman.Colours
---@field generate_palette fun(options: Everman.Config, theme: Everman.Backgrounds, name: Everman.Variant?): Everman.Palette

---@class Everman.Highlighter
---@field generate_syntax fun(palette: Everman.Palette, options: Everman.Config): Everman.Highlights

---@class Everman.ColourUtility
---@field blend fun(foreground: string, alpha: string|number, background: string): string
---@field blend_bg fun(hex: string, amount: string|number, bg: string?): string
---@field darken fun(hex: string, amount: string|number, bg: string?): string
---@field blend_fg fun(hex: string, amount: string|number, bg: string?): string
---@field lighten fun(hex: string, amount: string|number, bg: string?): string
