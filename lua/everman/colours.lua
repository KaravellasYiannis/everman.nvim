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
		bg_dim = "#c3cfc4",
		bg0 = "#ccd9cf",
		bg1 = "#c4d2c5",
		bg2 = "#bfcdc1",
		bg3 = "#bbc8bb",
		bg4 = "#b2c0b3",
		bg5 = "#a5b3a7",
		bg_visual = "#b8c9b3",
		bg_red = "#d9c2c6",
		bg_green = "#c2d2bd",
		bg_blue = "#d2e4ef",
		bg_yellow = "#dbcfb7",
		bg_purple = "#d4c4dc",
	},
}

---@type table<Everman.Backgrounds, Everman.PaletteBase>
local base_palette = {
	light = {
		fg = "#3b4349",
		red = "#8f312f",
		orange = "#7e4014",
		yellow = "#6b4c00",
		green = "#4c5601",
		aqua = "#1d5b44",
		blue = "#225673",
		purple = "#7c3a68",
		grey0 = "#687063",
		grey1 = "#484e47",
		grey2 = "#414a42",
		statusline1 = "#516231",
		statusline2 = "#525e64",
		statusline3 = "#944343",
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
