-- indent-blankline.nvim
-- By default the guides use Whitespace and the current scope uses LineNr, which in lucid are nearly the same grey.
-- Quieter guides and a brighter scope make the current block easy to find.
-- snacks.lua does the same for snacks.indent (handled in the snacks.lua file)
return function(c)
	return {
        IblIndent = { fg = c.fg_gutter },
        IblWhitespace = { fg = c.fg_gutter },
        IblScope = { fg = c.pink },
	}
end
