-- Writes every generated file (extras/ and docs/colors-*.tex) from the palettes in lua/lucid/palette/
-- Run `lua build.lua` from the repo root.
--
-- Each name in M.extras is a module in this folder that returns one output, or a list of them:
--   { path = "extras/foot/lucid-{{variant}}.ini", template = [=[ … ]=] }
--
-- A path with {{variant}} in it is written once per palette.
-- Any other path is written once, and its template names each palette's colors with the palette's name in front ({{dark.bg}}, {{light.bg.hex}}) for programs that keep both variants in one file
-- template.lua has the placeholder syntax.

local template = require("lucid.extra.template")

local M = {}

M.variants = { "dark", "light" }

M.extras = { "foot", "zathura", "hyprland", "neomutt", "noctalia", "firefox", "latex" }

-- What a template can refer to for one palette: its colors, color0–color15 for the terminal colors, and variant.
-- Builds a table with the variant name and palette values
local function names(variant)
	local palette = require("lucid.palette." .. variant)
	local result = { variant = variant }
	for name, value in pairs(palette) do
		if type(value) == "string" then
			result[name] = value
		end
	end
	for i, value in ipairs(palette.terminal) do
		result["color" .. (i - 1)] = value
	end
	return result
end

local windows = package.config:sub(1, 1) == "\\"

-- Works on Windows even though no one who knows how to read this code should be using Windows
local function mkdir(dir)
	if windows then
		os.execute('mkdir "' .. dir:gsub("/", "\\") .. '" 2>nul')
	else
		os.execute("mkdir -p '" .. dir .. "'")
	end
end

-- File write with path and file text
local function write(path, text)
	local file = io.open(path, "wb")
	if not file then
		mkdir(path:match("^(.*)/[^/]*$"))
		file = assert(io.open(path, "wb"))
	end
	file:write(text)
	file:close()
end

-- root: the repo root, where extras/ and docs/ are written (default ".")
function M.build(root)
	root = root or "."
	local palettes = {}
	for _, variant in ipairs(M.variants) do
		palettes[variant] = names(variant)
	end

	for _, extra in ipairs(M.extras) do
		local where = "lua/lucid/extra/" .. extra .. ".lua"
		local outputs = require("lucid.extra." .. extra)
		if outputs.path then
			outputs = { outputs }
		end
		for _, output in ipairs(outputs) do
			if output.path:find("{{variant}}", 1, true) then
				for _, variant in ipairs(M.variants) do
					local path = template.fill(output.path, palettes[variant], where)
					write(root .. "/" .. path, template.fill(output.template, palettes[variant], where))
					print(path)
				end
			else
				write(root .. "/" .. output.path, template.fill(output.template, palettes, where))
				print(output.path)
			end
		end
	end
end

return M
