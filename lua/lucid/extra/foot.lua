-- foot: one file per variant, holding a [colors-dark] or [colors-light] section
-- foot.ini includes both, and lucid-mode picks which one new windows start in
return {
	path = "extras/foot/lucid-{{variant}}.ini",
	template = [=[
# lucid {{variant}} for foot. Generated from lua/lucid/palette/{{variant}}.lua by lua/lucid/extra/foot.lua; edit those, not this file.
# Include both lucid-dark.ini and lucid-light.ini from foot.ini; see the README.
# foot older than 1.26 calls these sections [colors] and [colors2].

[colors-{{variant}}]
foreground={{fg.hex}}
background={{bg.hex}}
selection-foreground={{fg.hex}}
selection-background={{selection.hex}}

regular0={{color0.hex}}
regular1={{color1.hex}}
regular2={{color2.hex}}
regular3={{color3.hex}}
regular4={{color4.hex}}
regular5={{color5.hex}}
regular6={{color6.hex}}
regular7={{color7.hex}}

bright0={{color8.hex}}
bright1={{color9.hex}}
bright2={{color10.hex}}
bright3={{color11.hex}}
bright4={{color12.hex}}
bright5={{color13.hex}}
bright6={{color14.hex}}
bright7={{color15.hex}}
]=],
}
