-- NeoMutt: one file per variant
-- lucid-mode links  ~/.local/state/lucid/neomutt.muttrc to one of them.

return {
	path = "extras/neomutt/lucid-{{variant}}.muttrc",
	template = [=[
# lucid {{variant}} for NeoMutt. Generated from lua/lucid/palette/{{variant}}.lua by lua/lucid/extra/neomutt.lua; edit those, not this file.
# lucid-mode links ~/.local/state/lucid/neomutt.muttrc to the current variant:
#   source ~/.local/state/lucid/neomutt.muttrc
#
# The colors are hex, so NeoMutt needs a 24-bit terminal (in foot: term=foot-direct).
#
# Syntax: color <object> [attribute ...] <foreground> <background> [pattern]
# "default" means the terminal's own color.

# Interface
color normal              {{fg}}               {{bg}}
color indicator           bold {{on_accent}}   {{cyan}}
color status              bold {{green}}       default
color search              bold {{purple}}      default
color message             {{cyan}}             default
color error               {{red}}              default
color warning             {{yellow}}           default
color prompt              {{blue}}             default
color progress            {{on_accent}}        {{blue}}
color markers             {{red}}              default
color tilde               {{bg_strong}}        default

# Message list. The line color also covers the flags, thread tree and separators.
# Later lines win where several match.
color index               {{purple}}           default  ~A
color index_number        {{purple}}           default
color index_author        {{cyan}}             default
color index_subject       {{fg_strong}}        default
color index_date          {{blue}}             default

color index               bold {{purple}}      default  ~N   # new
color index_author        bold {{green}}       default  ~N
color index_subject       bold {{purple}}      default  ~N
color index_date          bold {{blue}}        default  ~N

color index               bold {{yellow}}      default  ~T   # tagged
color index_author        bold {{red}}         default  ~T
color index_subject       bold {{fg_strong}}   default  ~T

# Message headers
color hdrdefault          {{blue}}             default
color header              bold {{purple}}      default  '^from:'
color header              bold {{cyan}}        default  '^subject:'
color header              bold {{fg_strong}}   default  '^b?cc:'

# Message body
color quoted0             {{yellow}}           default
color quoted1             {{green}}            default
color quoted2             {{blue}}             default
color quoted3             {{cyan}}             default
color quoted4             {{red}}              default
color quoted5             bold {{red}}         default
color signature           bold {{green}}       default
color attachment          {{fg_strong}}        default
color bold                bold {{fg_strong}}   default
color italic              italic {{fg}}        default
color underline           underline {{fg}}     default

color body                bold {{red}}         default  '[-a-z_0-9.%$+]+@[-a-z_0-9.]+'
color body                bold {{blue}}        default  '(https?|ftp)://[^ >)]+'
color body                {{green}}            default  '`[^`]*`'
color body                bold {{blue}}        default  '^# .*'
color body                bold {{cyan}}        default  '^## .*'
color body                bold {{green}}       default  '^### .*'
color body                {{yellow}}           default  '^[[:space:]]*[-*] '
color body                bold {{cyan}}        default  '[;:][-o][)(/|]'
color body                bold {{cyan}}        default  '[;:][)(|]'
color body                bold {{cyan}}        default  '(^| )[*][^*]+[*]'
color body                {{red}}              default  'BAD signature'
color body                {{cyan}}             default  'Good signature'
color body                {{fg_gutter}}        default  '^gpg: Good signature .*'
color body                bold {{yellow}}      default  '^gpg: '
color body                bold {{on_accent}}   {{red}}  '^gpg: BAD signature from.*'

# Compose screen
color compose header            {{blue}}       default
color compose security_encrypt  {{green}}      default
color compose security_sign     {{blue}}       default
color compose security_both     {{teal}}       default
color compose security_none     {{fg_faint}}   default

# Sidebar. The open mailbox uses the indicator colors.
color sidebar_divider     {{bg_strong}}        default
color sidebar_highlight   {{yellow}}           default
color sidebar_new         {{green}}            default
color sidebar_flagged     {{red}}              default
]=],
}
