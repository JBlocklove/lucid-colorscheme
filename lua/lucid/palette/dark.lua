-- lucid dark
--
-- Every color the dark theme uses lives here. Neovim reads this file directly
--`lua build.lua` turns it into the files in extras/ and docs/.

local c = {
	-- Backgrounds
	bg_darker = "#141625", -- tab line fill
	bg_dark = "#1b1c2e", -- floats, popup menus, statusline
	bg = "#212337", -- main background
	bg_highlight = "#2c2e43", -- cursorline, color column
	bg_strong = "#383b52", -- selected menu item, matching words, terminal black
	border = "#474b64", -- window borders, separators, whitespace markers
	selection = "#464163", -- visual selection

	-- Foregrounds
	fg_gutter = "#5c617d", -- line numbers, end-of-line markers
	fg_faint = "#828aab", -- brackets, delimiters, inactive text
	comment = "#8192e2", -- comments: low chroma so they don't blend into the blue background
	fg_dim = "#b5c5e0", -- secondary text, statusline
	fg = "#c5e1fb", -- main text
	fg_strong = "#e4f3fa", -- emphasis, terminal bright white
	on_accent = "#1b1c2e", -- text on an accent-colored block (search match, mode label)

	-- Accents
	red = "#ff898b", -- errors, builtin variables (self)
	coral = "#faa6b0", -- parameters
	orange = "#ff9f6c", -- numbers, constants, builtin functions
	yellow = "#fcc369", -- types, modules, warnings
	green = "#39eeba", -- strings, added lines
	teal = "#41dfcf", -- characters, hints
	cyan = "#13dcf6", -- operators, info
	blue = "#4f99ff", -- functions, changed lines, titles
	lavender = "#adb0f6", -- fields, properties, current line number
	purple = "#c59efe", -- keywords
	pink = "#eca9ef", -- escapes, macros, special symbols

	-- Highlights behind text
    -- They look kinda ugly but give good contrast
	diff_add = "#2e4b52", -- green
	diff_add_text = "#346664", -- green: added words inside a changed line (gitsigns)
	diff_change = "#2b344f", -- blue
	diff_text = "#374b71", -- blue: the changed part of a changed line
	diff_delete = "#4d394a", -- red
	diff_delete_text = "#6b4756", -- red: deleted words inside a changed line (gitsigns)
	search = "#2f596f", -- cyan: search matches
}

-- Terminal colors 0–15 (0–7 normal, 8–15 bright)
c.terminal = {
	c.bg_strong, -- 0  black
	c.red, -- 1  red
	c.green, -- 2  green
	c.yellow, -- 3  yellow
	c.blue, -- 4  blue
	c.purple, -- 5  magenta
	c.cyan, -- 6  cyan
	c.fg_dim, -- 7  white
	c.fg_faint, -- 8  bright black: dim text
	"#ffa5a4", -- 9  bright red
	"#52ffca", -- 10 bright green
	"#ffd89d", -- 11 bright yellow
	"#83bdff", -- 12 bright blue
	"#d4b8ff", -- 13 bright magenta
	"#67e9ff", -- 14 bright cyan
	c.fg_strong, -- 15 bright white
}

return c
