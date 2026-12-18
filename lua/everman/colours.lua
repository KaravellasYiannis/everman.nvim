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
		bg_dim = "#e4e4e6",
		bg0 = "#f1f1f2",
		bg1 = "#e9e9eb",
		bg2 = "#e3e3e5",
		bg3 = "#dbdbde",
		bg4 = "#d1d1d5",
		bg5 = "#c3c3c8",
		bg_visual = "#cad4e4",
		bg_red = "#ecc8cf",
		bg_green = "#cce2c4",
		bg_blue = "#cde4f5",
		bg_yellow = "#efdeb7",
		bg_purple = "#e1ccec",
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
		yellow = "#dbb56b",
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

local dracula_overrides = {
	fg = "#f8f8f2",
	red = "#ff79c6",
	orange = "#ffb86c",
	yellow = "#f1fa8c",
	green = "#50fa7b",
	aqua = "#ff79c6",
	blue = "#8be9fd",
	purple = "#bd93f9",
	grey0 = "#6272a4",
	grey1 = "#8796c3",
	grey2 = "#a9b5d6",
	statusline1 = "#bd93f9",
	statusline2 = "#50fa7b",
	statusline3 = "#ff79c6",
	bg_dim = "#21222c",
	bg0 = "#282a36",
	bg1 = "#303241",
	bg2 = "#383a4a",
	bg3 = "#44475a",
	bg4 = "#4d5168",
	bg5 = "#585f7d",
	bg_visual = "#44475a",
	bg_red = "#492f3b",
	bg_green = "#304637",
	bg_blue = "#31444f",
	bg_yellow = "#434638",
	bg_purple = "#3e3550",
}

---Generates the colour palette based on the user's config
M.generate_palette = function(options, theme, name)
	local overrides = theme == "dark" and name ~= "everman-forest" and dark_overrides or {}
	if theme == "dark" and name == "everman-dracula" then
		overrides = dracula_overrides
	end
	---@type Everman.Palette
	local combined_palette = vim.tbl_extend("force", base_palette[theme], backgrounds[theme], overrides)
	options.colours_override(combined_palette)

	return combined_palette
end

return M
