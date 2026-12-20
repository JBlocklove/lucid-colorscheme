-- lucid light
--
-- The same names as palette/dark.lua, with light-theme values. Each color does the same job as its dark counterpart

local c = {
	-- Backgrounds.
	bg_darker = "#c8cfe4", -- tab line fill
	bg_dark = "#d6dcee", -- floats, popup menus, statusline
	bg = "#e2e7f7", -- main background: a soft periwinkle grey, well short of white
	bg_highlight = "#d6dcf0", -- cursorline, color column
	bg_strong = "#c6cde5", -- selected menu item, matching words, terminal black
	border = "#b2bad2", -- window borders, separators, whitespace markers
	selection = "#d0c8f3", -- visual selection

	-- Foregrounds
	fg_gutter = "#a1a8c2", -- line numbers, end-of-line markers
	fg_faint = "#8790ac", -- brackets, delimiters, inactive text
	comment = "#576cb7", -- comments
	fg_dim = "#4c5777", -- secondary text, statusline
	fg = "#273357", -- main text: deep indigo rather than black
	fg_strong = "#161c3b", -- emphasis, terminal bright white
	on_accent = "#f5f7fd", -- text on an accent-colored block (search match, mode label)

	-- Accents
	red = "#d73843", -- errors, builtin variables (self)
	coral = "#d1546e", -- parameters
	orange = "#d55d0d", -- numbers, constants, builtin functions
	yellow = "#b67915", -- types, modules, warnings
	green = "#039c61", -- strings, added lines
	teal = "#009585", -- characters, hints
	cyan = "#008dad", -- operators, info
	blue = "#0e75e5", -- functions, changed lines, titles
	lavender = "#716ed3", -- fields, properties, current line number
	purple = "#9351dd", -- keywords
	pink = "#be4bb1", -- escapes, macros, special symbols

	-- Highlights behind text
	diff_add = "#bfd9d8", -- green
	diff_add_text = "#a0cbbd", -- green: added words inside a changed line (gitsigns)
	diff_change = "#c9d9f6", -- blue
	diff_text = "#adc9f5", -- blue: the changed part of a changed line
	diff_delete = "#e6cbd6", -- red
	diff_delete_text = "#e7aeb5", -- red: deleted words inside a changed line (gitsigns)
	search = "#a9cadf", -- cyan: search matches
}

-- Terminal colors 0–15
c.terminal = {
	c.bg_strong, -- 0  black
	c.red, -- 1  red
	c.green, -- 2  green
	c.yellow, -- 3  yellow
	c.blue, -- 4  blue
	c.purple, -- 5  magenta
	c.cyan, -- 6  cyan
	c.fg_dim, -- 7  white
	c.fg_faint, -- 8  bright black: dim text, shell autosuggestions
	"#c21e32", -- 9  bright red
	"#008753", -- 10 bright green
	"#a06800", -- 11 bright yellow
	"#0064c9", -- 12 bright blue
	"#813dc9", -- 13 bright magenta
	"#007a96", -- 14 bright cyan
	c.fg_strong, -- 15 bright white
}

return c
