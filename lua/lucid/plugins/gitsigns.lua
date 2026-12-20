-- gitsigns.nvim

return function(c)
	return {
		GitSignsAddInline = { bg = c.diff_add_text },
		GitSignsChangeInline = { bg = c.diff_text },
		GitSignsDeleteInline = { bg = c.diff_delete_text },
	}
end
