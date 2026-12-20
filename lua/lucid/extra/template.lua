-- Fills in the {{…}} placeholders in a template.
--
--   {{name}}       #rrggbb
--   {{name.hex}}   rrggbb
--   {{name.rgb}}   r, g, b   (decimal, for rgba(…) with transparency)
--
-- name is any color in the palette, color0–color15 for the terminal colors, or variant ("dark" or "light")
-- A template that holds both variants in one file names the palette first: {{dark.bg}}, {{light.bg.hex}}

local M = {}

local function rgb(hex)
	return ("%d, %d, %d"):format(
		tonumber(hex:sub(2, 3), 16),
		tonumber(hex:sub(4, 5), 16),
		tonumber(hex:sub(6, 7), 16)
	)
end

-- names: what placeholders can refer to; where: shown in error messages
function M.fill(text, names, where)
	local filled = text:gsub("{{%s*([%a_][%w_.]*)%s*}}", function(name)
		local path, form = name:match("^(.+)%.(%a+)$")
		if form ~= "hex" and form ~= "rgb" then
			path, form = name, nil
		end
		local value = names
		for key in path:gmatch("[^.]+") do
			value = type(value) == "table" and value[key] or nil
		end
		if type(value) ~= "string" then
			error(("unknown name '%s' in %s"):format(name, where), 0)
		end
		if form == "hex" then
			return value:sub(2)
		elseif form == "rgb" then
			return rgb(value)
		end
		return value
	end)
	return filled
end

return M
