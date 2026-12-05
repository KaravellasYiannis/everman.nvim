---@class Everman.Colours
local M = {}

---@type Everman.PaletteBackgrounds
local backgrounds = {
  dark = {
    bg_dim = "#232a2e",
    bg0 = "#2d353b",
    bg1 = "#343f44",
    bg2 = "#3d484d",
    bg3 = "#475258",
    bg4 = "#4f585e",
    bg5 = "#56635f",
    bg_visual = "#543a48",
    bg_red = "#514045",
    bg_green = "#425047",
    bg_blue = "#3a515d",
    bg_yellow = "#4d4c43",
    bg_purple = "#4a444e",
  },
  light = {
    bg_dim = "#efebd4",
    bg0 = "#fdf6e3",
    bg1 = "#f4f0d9",
    bg2 = "#efebd4",
    bg3 = "#e6e2cc",
    bg4 = "#e0dcc7",
    bg5 = "#bdc3af",
    bg_visual = "#eaedc8",
    bg_red = "#fde3da",
    bg_green = "#f0f1d2",
    bg_blue = "#e9f0e9",
    bg_yellow = "#faedcd",
    bg_purple = "#fae8e2",
  },
}

---@type table<Everman.Backgrounds, Everman.PaletteBase>
local base_palette = {
  light = {
    fg = "#5c6a72",
    red = "#f85552",
    orange = "#f57d26",
    yellow = "#dfa000",
    green = "#8da101",
    aqua = "#35a77c",
    blue = "#3a94c5",
    purple = "#df69ba",
    grey0 = "#a6b0a0",
    grey1 = "#939f91",
    grey2 = "#829181",
    statusline1 = "#93b259",
    statusline2 = "#708089",
    statusline3 = "#e66868",
    none = "NONE",
  },
  dark = {
    fg = "#d3c6aa",
    red = "#e67e80",
    orange = "#e69875",
    yellow = "#dbbc7f",
    green = "#a7c080",
    aqua = "#83c092",
    blue = "#7fbbb3",
    purple = "#d699b6",
    grey0 = "#7a8478",
    grey1 = "#859289",
    grey2 = "#9da9a0",
    statusline1 = "#a7c080",
    statusline2 = "#d3c6aa",
    statusline3 = "#e67e80",
    none = "NONE",
  },
}

local dark_overrides = {
  fg = "#d4bb92",
  bg_dim = "#161c19",
  bg0 = "#1f2624",
  bg1 = "#262e2b",
  bg2 = "#2f3734",
  bg3 = "#38413d",
  bg4 = "#414943",
  bg5 = "#4a544e",
  bg_visual = "#4a2d3c",
  bg_red = "#473339",
  bg_green = "#38433b",
  bg_blue = "#304451",
  bg_yellow = "#433f37",
  bg_purple = "#403742",
}

---Generates the colour palette based on the user's config
M.generate_palette = function(options, theme, name)
  local overrides = theme == "dark" and name ~= "everman-forest" and dark_overrides or {}
  ---@type Everman.Palette
  local combined_palette = vim.tbl_extend("force", base_palette[theme], backgrounds[theme], overrides)
  options.colours_override(combined_palette)

  return combined_palette
end

return M
