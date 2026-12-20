-- Firefox: a static theme add-on holding both variants; Firefox follows the
-- system's light or dark setting. The flake zips it into an .xpi. JSON has
-- no comments, so the file has no header.
--
-- Tabs: the selected tab is the background furthest from the tab bar (frame),
-- so it stands out even when userChrome hides the tab line. In dark that's
-- bg_strong, the lightest background; in light the backgrounds get darker
-- toward bg_darker, so it's on_accent, the lightest color in the palette.
-- Background tabs use the dimmer text color that stays readable on the tab
-- bar (fg_faint in dark, fg_dim in light) and the selected tab fg_strong.
-- tab_background_separator is left out: Firefox stopped drawing it in 89.
return {
	path = "extras/firefox/manifest.json",
	template = [=[
{
  "manifest_version": 2,
  "name": "Lucid",
  "version": "1.1",
  "description": "Lucid color scheme. Light when the system is light, dark when it is dark.",
  "browser_specific_settings": {
    "gecko": { "id": "{f9724e74-93e3-4e31-8970-3c2ab41e8bd2}" }
  },
  "theme": {
    "colors": {
      "frame": "{{light.bg_darker}}",
      "frame_inactive": "{{light.bg_darker}}",
      "tab_background_text": "{{light.fg_dim}}",
      "tab_selected": "{{light.on_accent}}",
      "tab_text": "{{light.fg_strong}}",
      "tab_line": "{{light.blue}}",
      "tab_loading": "{{light.blue}}",
      "toolbar": "{{light.bg_dark}}",
      "toolbar_text": "{{light.fg}}",
      "bookmark_text": "{{light.fg}}",
      "icons": "{{light.fg_dim}}",
      "icons_attention": "{{light.blue}}",
      "button_background_hover": "{{light.bg_strong}}",
      "button_background_active": "{{light.border}}",
      "toolbar_top_separator": "{{light.bg_darker}}",
      "toolbar_bottom_separator": "{{light.border}}",
      "toolbar_vertical_separator": "{{light.border}}",
      "toolbar_field": "{{light.bg}}",
      "toolbar_field_text": "{{light.fg}}",
      "toolbar_field_border": "{{light.border}}",
      "toolbar_field_focus": "{{light.bg}}",
      "toolbar_field_text_focus": "{{light.fg}}",
      "toolbar_field_border_focus": "{{light.blue}}",
      "toolbar_field_highlight": "{{light.selection}}",
      "toolbar_field_highlight_text": "{{light.fg}}",
      "popup": "{{light.bg_dark}}",
      "popup_text": "{{light.fg}}",
      "popup_border": "{{light.border}}",
      "popup_highlight": "{{light.bg_strong}}",
      "popup_highlight_text": "{{light.fg}}",
      "sidebar": "{{light.bg_dark}}",
      "sidebar_text": "{{light.fg}}",
      "sidebar_border": "{{light.border}}",
      "sidebar_highlight": "{{light.bg_strong}}",
      "sidebar_highlight_text": "{{light.fg}}",
      "ntp_background": "{{light.bg}}",
      "ntp_card_background": "{{light.bg_dark}}",
      "ntp_text": "{{light.fg}}"
    },
    "properties": { "color_scheme": "light" }
  },
  "dark_theme": {
    "colors": {
      "frame": "{{dark.bg_darker}}",
      "frame_inactive": "{{dark.bg_darker}}",
      "tab_background_text": "{{dark.fg_faint}}",
      "tab_selected": "{{dark.bg_strong}}",
      "tab_text": "{{dark.fg_strong}}",
      "tab_line": "{{dark.blue}}",
      "tab_loading": "{{dark.blue}}",
      "toolbar": "{{dark.bg_dark}}",
      "toolbar_text": "{{dark.fg}}",
      "bookmark_text": "{{dark.fg}}",
      "icons": "{{dark.fg_dim}}",
      "icons_attention": "{{dark.blue}}",
      "button_background_hover": "{{dark.bg_strong}}",
      "button_background_active": "{{dark.border}}",
      "toolbar_top_separator": "{{dark.bg_darker}}",
      "toolbar_bottom_separator": "{{dark.border}}",
      "toolbar_vertical_separator": "{{dark.border}}",
      "toolbar_field": "{{dark.bg}}",
      "toolbar_field_text": "{{dark.fg}}",
      "toolbar_field_border": "{{dark.border}}",
      "toolbar_field_focus": "{{dark.bg}}",
      "toolbar_field_text_focus": "{{dark.fg}}",
      "toolbar_field_border_focus": "{{dark.blue}}",
      "toolbar_field_highlight": "{{dark.selection}}",
      "toolbar_field_highlight_text": "{{dark.fg}}",
      "popup": "{{dark.bg_dark}}",
      "popup_text": "{{dark.fg}}",
      "popup_border": "{{dark.border}}",
      "popup_highlight": "{{dark.bg_strong}}",
      "popup_highlight_text": "{{dark.fg}}",
      "sidebar": "{{dark.bg_dark}}",
      "sidebar_text": "{{dark.fg}}",
      "sidebar_border": "{{dark.border}}",
      "sidebar_highlight": "{{dark.bg_strong}}",
      "sidebar_highlight_text": "{{dark.fg}}",
      "ntp_background": "{{dark.bg}}",
      "ntp_card_background": "{{dark.bg_dark}}",
      "ntp_text": "{{dark.fg}}"
    },
    "properties": { "color_scheme": "dark" }
  }
}
]=],
}
