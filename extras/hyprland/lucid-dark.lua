-- lucid dark for Hyprland (hyprland.lua). Generated from lua/lucid/palette/dark.lua by lua/lucid/extra/hyprland.lua; edit those, not this file.
-- Load it from hyprland.lua (Hyprland 0.55+), after your own hl.config calls:
--   local lucid = dofile(os.getenv("HOME") .. "/.local/state/lucid/hyprland.lua")
-- It applies the colors below and returns every palette color, e.g. lucid.blue.

local c = {
	bg_darker = "rgb(141625)",
	bg_dark = "rgb(1b1c2e)",
	bg = "rgb(212337)",
	bg_highlight = "rgb(2c2e43)",
	bg_strong = "rgb(383b52)",
	border = "rgb(474b64)",
	selection = "rgb(464163)",
	fg_gutter = "rgb(5c617d)",
	fg_faint = "rgb(828aab)",
	comment = "rgb(8192e2)",
	fg_dim = "rgb(b5c5e0)",
	fg = "rgb(c5e1fb)",
	fg_strong = "rgb(e4f3fa)",
	on_accent = "rgb(1b1c2e)",
	red = "rgb(ff898b)",
	coral = "rgb(faa6b0)",
	orange = "rgb(ff9f6c)",
	yellow = "rgb(fcc369)",
	green = "rgb(39eeba)",
	teal = "rgb(41dfcf)",
	cyan = "rgb(13dcf6)",
	blue = "rgb(4f99ff)",
	lavender = "rgb(adb0f6)",
	purple = "rgb(c59efe)",
	pink = "rgb(eca9ef)",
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
