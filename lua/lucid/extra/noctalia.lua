-- Noctalia: both variants in one color scheme file, so each color names its
-- palette ({{dark.bg}}). JSON has no comments, so the file has no header.
return {
	path = "extras/noctalia/Lucid.json",
	template = [=[
{
  "dark": {
    "mPrimary": "{{dark.purple}}",
    "mOnPrimary": "{{dark.on_accent}}",
    "mSecondary": "{{dark.blue}}",
    "mOnSecondary": "{{dark.on_accent}}",
    "mTertiary": "{{dark.green}}",
    "mOnTertiary": "{{dark.on_accent}}",
    "mError": "{{dark.red}}",
    "mOnError": "{{dark.on_accent}}",
    "mSurface": "{{dark.bg}}",
    "mOnSurface": "{{dark.fg}}",
    "mSurfaceVariant": "{{dark.bg_highlight}}",
    "mOnSurfaceVariant": "{{dark.fg_dim}}",
    "mOutline": "{{dark.border}}",
    "mShadow": "{{dark.bg_darker}}",
    "mHover": "{{dark.bg_strong}}",
    "mOnHover": "{{dark.fg}}",
    "terminal": {
      "background": "{{dark.bg}}",
      "foreground": "{{dark.fg}}",
      "cursor": "{{dark.fg}}",
      "cursorText": "{{dark.bg}}",
      "selectionBg": "{{dark.selection}}",
      "selectionFg": "{{dark.fg}}",
      "normal": {
        "black": "{{dark.color0}}",
        "red": "{{dark.color1}}",
        "green": "{{dark.color2}}",
        "yellow": "{{dark.color3}}",
        "blue": "{{dark.color4}}",
        "magenta": "{{dark.color5}}",
        "cyan": "{{dark.color6}}",
        "white": "{{dark.color7}}"
      },
      "bright": {
        "black": "{{dark.color8}}",
        "red": "{{dark.color9}}",
        "green": "{{dark.color10}}",
        "yellow": "{{dark.color11}}",
        "blue": "{{dark.color12}}",
        "magenta": "{{dark.color13}}",
        "cyan": "{{dark.color14}}",
        "white": "{{dark.color15}}"
      }
    }
  },
  "light": {
    "mPrimary": "{{light.blue}}",
    "mOnPrimary": "{{light.on_accent}}",
    "mSecondary": "{{light.purple}}",
    "mOnSecondary": "{{light.on_accent}}",
    "mTertiary": "{{light.green}}",
    "mOnTertiary": "{{light.on_accent}}",
    "mError": "{{light.red}}",
    "mOnError": "{{light.on_accent}}",
    "mSurface": "{{light.bg}}",
    "mOnSurface": "{{light.fg}}",
    "mSurfaceVariant": "{{light.bg_highlight}}",
    "mOnSurfaceVariant": "{{light.fg_dim}}",
    "mOutline": "{{light.border}}",
    "mShadow": "{{light.bg_darker}}",
    "mHover": "{{light.bg_strong}}",
    "mOnHover": "{{light.fg}}",
    "terminal": {
      "background": "{{light.bg}}",
      "foreground": "{{light.fg}}",
      "cursor": "{{light.fg}}",
      "cursorText": "{{light.bg}}",
      "selectionBg": "{{light.selection}}",
      "selectionFg": "{{light.fg}}",
      "normal": {
        "black": "{{light.color0}}",
        "red": "{{light.color1}}",
        "green": "{{light.color2}}",
        "yellow": "{{light.color3}}",
        "blue": "{{light.color4}}",
        "magenta": "{{light.color5}}",
        "cyan": "{{light.color6}}",
        "white": "{{light.color7}}"
      },
      "bright": {
        "black": "{{light.color8}}",
        "red": "{{light.color9}}",
        "green": "{{light.color10}}",
        "yellow": "{{light.color11}}",
        "blue": "{{light.color12}}",
        "magenta": "{{light.color13}}",
        "cyan": "{{light.color14}}",
        "white": "{{light.color15}}"
      }
    }
  }
}
]=],
}
