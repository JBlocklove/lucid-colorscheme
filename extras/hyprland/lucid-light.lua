-- lucid light for Hyprland (hyprland.lua). Generated from lua/lucid/palette/light.lua by lua/lucid/extra/hyprland.lua; edit those, not this file.
-- Load it from hyprland.lua (Hyprland 0.55+), after your own hl.config calls:
--   local lucid = dofile(os.getenv("HOME") .. "/.local/state/lucid/hyprland.lua")
-- It applies the colors below and returns every palette color, e.g. lucid.blue.

local c = {
	bg_darker = "rgb(c8cfe4)",
	bg_dark = "rgb(d6dcee)",
	bg = "rgb(e2e7f7)",
	bg_highlight = "rgb(d6dcf0)",
	bg_strong = "rgb(c6cde5)",
	border = "rgb(b2bad2)",
	selection = "rgb(d0c8f3)",
	fg_gutter = "rgb(a1a8c2)",
	fg_faint = "rgb(8790ac)",
	comment = "rgb(576cb7)",
	fg_dim = "rgb(4c5777)",
	fg = "rgb(273357)",
	fg_strong = "rgb(161c3b)",
	on_accent = "rgb(f5f7fd)",
	red = "rgb(d73843)",
	coral = "rgb(d1546e)",
	orange = "rgb(d55d0d)",
	yellow = "rgb(b67915)",
	green = "rgb(039c61)",
	teal = "rgb(009585)",
	cyan = "rgb(008dad)",
	blue = "rgb(0e75e5)",
	lavender = "rgb(716ed3)",
	purple = "rgb(9351dd)",
	pink = "rgb(be4bb1)",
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
