-- markview.nvim
-- markview builds its colors (headings, callouts, checkboxes, list markers) from these group names, falling back to @markup.heading
-- Without them everything is the same blue
-- This gives each heading level its own color and points markview at them
return function()
	local groups = {}
	for level = 1, 6 do
		groups["@markup.heading." .. level .. ".markdown"] = { link = "@markup.heading." .. level }
	end
	return groups
end
