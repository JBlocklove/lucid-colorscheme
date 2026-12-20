-- The palette page in docs/: docs/lucid.tex loads colors-dark.tex, draws a page, then loads colors-light.tex and draws it again.
return {
	path = "docs/colors-{{variant}}.tex",
	template = [=[
% Generated from lua/lucid/palette/{{variant}}.lua by lua/lucid/extra/latex.lua; edit those, not this file. docs/lucid.tex loads this.
\lucidcolor{bg_darker}{{{bg_darker.hex}}}
\lucidcolor{bg_dark}{{{bg_dark.hex}}}
\lucidcolor{bg}{{{bg.hex}}}
\lucidcolor{bg_highlight}{{{bg_highlight.hex}}}
\lucidcolor{bg_strong}{{{bg_strong.hex}}}
\lucidcolor{border}{{{border.hex}}}
\lucidcolor{selection}{{{selection.hex}}}
\lucidcolor{fg_gutter}{{{fg_gutter.hex}}}
\lucidcolor{fg_faint}{{{fg_faint.hex}}}
\lucidcolor{comment}{{{comment.hex}}}
\lucidcolor{fg_dim}{{{fg_dim.hex}}}
\lucidcolor{fg}{{{fg.hex}}}
\lucidcolor{fg_strong}{{{fg_strong.hex}}}
\lucidcolor{on_accent}{{{on_accent.hex}}}
\lucidcolor{red}{{{red.hex}}}
\lucidcolor{coral}{{{coral.hex}}}
\lucidcolor{orange}{{{orange.hex}}}
\lucidcolor{yellow}{{{yellow.hex}}}
\lucidcolor{green}{{{green.hex}}}
\lucidcolor{teal}{{{teal.hex}}}
\lucidcolor{cyan}{{{cyan.hex}}}
\lucidcolor{blue}{{{blue.hex}}}
\lucidcolor{lavender}{{{lavender.hex}}}
\lucidcolor{purple}{{{purple.hex}}}
\lucidcolor{pink}{{{pink.hex}}}
\lucidcolor{diff_add}{{{diff_add.hex}}}
\lucidcolor{diff_add_text}{{{diff_add_text.hex}}}
\lucidcolor{diff_change}{{{diff_change.hex}}}
\lucidcolor{diff_text}{{{diff_text.hex}}}
\lucidcolor{diff_delete}{{{diff_delete.hex}}}
\lucidcolor{diff_delete_text}{{{diff_delete_text.hex}}}
\lucidcolor{search}{{{search.hex}}}
\lucidcolor{term0}{{{color0.hex}}}
\lucidcolor{term1}{{{color1.hex}}}
\lucidcolor{term2}{{{color2.hex}}}
\lucidcolor{term3}{{{color3.hex}}}
\lucidcolor{term4}{{{color4.hex}}}
\lucidcolor{term5}{{{color5.hex}}}
\lucidcolor{term6}{{{color6.hex}}}
\lucidcolor{term7}{{{color7.hex}}}
\lucidcolor{term8}{{{color8.hex}}}
\lucidcolor{term9}{{{color9.hex}}}
\lucidcolor{term10}{{{color10.hex}}}
\lucidcolor{term11}{{{color11.hex}}}
\lucidcolor{term12}{{{color12.hex}}}
\lucidcolor{term13}{{{color13.hex}}}
\lucidcolor{term14}{{{color14.hex}}}
\lucidcolor{term15}{{{color15.hex}}}
]=],
}
