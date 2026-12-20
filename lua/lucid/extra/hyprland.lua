-- Hyprland (hyprland.lua, 0.55+): one file per variant
-- lucid-mode links ~/.local/state/lucid/hyprland.lua to one of them.
return {
	path = "extras/hyprland/lucid-{{variant}}.lua",
	template = [=[
-- lucid {{variant}} for Hyprland (hyprland.lua). Generated from lua/lucid/palette/{{variant}}.lua by lua/lucid/extra/hyprland.lua; edit those, not this file.
-- Load it from hyprland.lua (Hyprland 0.55+), after your own hl.config calls:
--   local lucid = dofile(os.getenv("HOME") .. "/.local/state/lucid/hyprland.lua")
-- It applies the colors below and returns every palette color, e.g. lucid.blue.

local c = {
	bg_darker = "rgb({{bg_darker.hex}})",
	bg_dark = "rgb({{bg_dark.hex}})",
	bg = "rgb({{bg.hex}})",
	bg_highlight = "rgb({{bg_highlight.hex}})",
	bg_strong = "rgb({{bg_strong.hex}})",
	border = "rgb({{border.hex}})",
	selection = "rgb({{selection.hex}})",
	fg_gutter = "rgb({{fg_gutter.hex}})",
	fg_faint = "rgb({{fg_faint.hex}})",
	comment = "rgb({{comment.hex}})",
	fg_dim = "rgb({{fg_dim.hex}})",
	fg = "rgb({{fg.hex}})",
	fg_strong = "rgb({{fg_strong.hex}})",
	on_accent = "rgb({{on_accent.hex}})",
	red = "rgb({{red.hex}})",
	coral = "rgb({{coral.hex}})",
	orange = "rgb({{orange.hex}})",
	yellow = "rgb({{yellow.hex}})",
	green = "rgb({{green.hex}})",
	teal = "rgb({{teal.hex}})",
	cyan = "rgb({{cyan.hex}})",
	blue = "rgb({{blue.hex}})",
	lavender = "rgb({{lavender.hex}})",
	purple = "rgb({{purple.hex}})",
	pink = "rgb({{pink.hex}})",
}

hl.config({
	general = {
		col = {
			active_border = c.blue,
			inactive_border = c.border,
		},
	},
	group = {
		col = {
			border_active = c.purple,
			border_inactive = c.border,
			border_locked_active = c.red,
			border_locked_inactive = c.border,
		},
		groupbar = {
			text_color = c.on_accent,
			text_color_inactive = c.fg,
			col = {
				active = c.purple,
				inactive = c.bg_strong,
				locked_active = c.red,
				locked_inactive = c.bg_strong,
			},
		},
	},
	misc = {
		background_color = c.bg_darker,
	},
})

return c
]=],
}
