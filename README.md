# Lucid Colorscheme

This is my colorscheme based off of [shaunsingh's moonlight.nvim](https://github.com/shaunsingh/moonlight.nvim), which has been my preferred colorscheme for the last few years.
I've tweaked the colors to give them a bit more contrast against the background color and added a light theme that's at least vaguely reminiscent of the same vibe.

The goal here is easy reading and I think I've managed that.

## Palettes

### Dark Palette
![Dark Palette](./docs/lucid-dark.png)

### Light Palette
![Light Palette](./docs/lucid-light.png)

## Repo Setup

The repo is a Neovim plugin, and its palettes, `lua/lucid/palette/{dark,light}.lua`, drive every color everywhere else too.
`lua build.lua` turns them into config files for other programs (`extras/`) and the palette page (`docs/`), the same way [tokyonight](https://github.com/folke/tokyonight.nvim) builds its extras.

```
.
├── lua
│   ├── lucid
│   │   ├── init.lua                    # entrypoint
│   │   ├── groups.lua                  # sets up highlight groups
│   │   ├── palette                     # the palettes: edit these to change a color
│   │   │   ├── dark.lua
│   │   │   └── light.lua
│   │   ├── plugins                     # configs for plugins that need extra setup
│   │   │   └── …
│   │   └── extra                       # templates for every other program
│   │       ├── init.lua                # list of extras, and the builder
│   │       ├── template.lua            # fills in {{name}} placeholders
│   │       └── foot.lua, zathura.lua, …
│   └── lualine
│       └── themes
│           └── lucid.lua
├── colors
│   └── lucid.lua                       # :colorscheme lucid
├── build.lua                           # lua build.lua: writes extras/ and docs/colors-*.tex
├── extras                              # generated: config files for other programs
├── docs
│   ├── lucid.tex                       # the palette page's layout
│   └── colors-*.tex, lucid.pdf, *.png  # generated
├── bin
│   └── lucid-mode                      # switches a program between dark, light (and off)
├── .github/workflows/build.yml         # regenerates extras/ and docs/ on push
├── flake.nix
└── README.md                           # you are here
```

**Generated files are CI's job.** On every push that touches the palettes, the templates or `docs/lucid.tex`, a GitHub Action runs `lua build.lua`, rebuilds the PDF and PNGs, and commits the result.
So a fresh clone always has working files in `extras/`, but you never need to commit them yourself.
The Action adds a commit on top of yours, so run `git pull --rebase` before your next push.
**If you want to contribute, do not push the generated extras.**

**Building needs only Lua.** Any Lua 5.1 or newer works, LuaJIT included; Neovim isn't required but can be used:

```sh
lua build.lua
```

## Programs
### Neovim

With `lazy.nvim`:

*Note: I have no actual idea if this works, I don't use `lazy.nvim`*

```lua
{ "jblocklove/lucid-colorscheme", lazy = false, priority = 1000,
  config = function() vim.cmd.colorscheme("lucid") end }
```

With Nix, the plugin is the flake's default package: `inputs.lucid.packages.${system}.default`.

**Dark or light:** lucid follows Neovim's `background` option.
Neovim sets it from the terminal's background color when it starts, so in a light terminal window you get the light theme without configuring anything (assuming the colorscheme provides that information).
To switch in a running Neovim, `:set background=light` (or `dark`); lualine follows.
To always use one, set `vim.o.background` before the `colorscheme` line.

**Changing highlights:** Everything is in `lua/lucid/groups.lua`, written for both variants.
Edit it and run `:colorscheme lucid` to see the change without restarting.
`:Inspect` shows which groups apply to the text under the cursor.

Neovim already links treesitter and LSP groups to the classic ones, and most plugins link theirs to core groups like `NormalFloat`, `Pmenu` and `Added`/`Changed`/`Removed`.
There's some extra TreeSitter configs in `groups.lua` for things that aren't covered.

#### Plugins

Plugins that need more than the core groups get a file in `lua/lucid/plugins/`.
Every file there is loaded automatically; there's nothing to configure, and a file for a plugin you don't use does no harm.
Each file starts with a comment saying what goes wrong without it.

| Plugin | What lucid adds |
|---|---|
| blink.cmp | Highlighting for matched characters (blink uses a group it never defines); kind icons in the colors of the syntax they stand for; borders in the border color |
| bufferline.nvim | All its groups, matching lucid's tab line (keep bufferline's `themable` option on, the default) |
| fidget.nvim | Nothing needed; it uses `Title`, `Question`, `WarningMsg` and friends |
| gitsigns.nvim | Backgrounds for changed words in word diff and inline previews, which otherwise show in reverse video |
| indent-blankline.nvim | Quieter guides and a brighter current scope |
| lualine.nvim | A theme: `options = { theme = "lucid" }` |
| markview.nvim | A color per heading level, which markview also uses for callouts and checkboxes |
| snacks.nvim | Indent guides like ibl's, picker matches in the completion menu's blue, dashboard colors |
| trouble.nvim | Text and file icons without the editor background showing through its window |
| which-key.nvim | Icon colors that match their names |
| mini.icons | The same icon fix, for which-key and snacks when they get icons from it |

`groups.lua` also gives markdown headings a color per level (red, orange, yellow, green, blue, purple), dims `PmenuKind` and `PmenuExtra` (the kind and detail columns of completion menus), and sets `NonText` to `fg_faint`, since many plugins use it for secondary text like directory names and git blame.

**Adding a plugin.** Open something the plugin draws and run `:Inspect` on it, or list its groups with `:highlight` plus the group prefix (for example, `:highlight Neogit`, then press Tab).
Then create `lua/lucid/plugins/<name>.lua`:

```lua
-- neogit example
return function(c)
	return {
		NeogitBranch = { fg = c.blue, bold = true },
		NeogitRemote = { link = "Comment" },
	}
end
```

and run `:colorscheme lucid`.
Linking to existing groups (`@function`, `Comment`, `FloatBorder`) keeps a plugin in step with the rest of the theme.
One thing to watch for: a group that links to `Normal` carries the editor background, which shows as a block inside floating windows; give such groups an `fg` only.

### Other programs

Each program's files are in `extras/<program>/`.
Most programs load one file from `~/.local/state/lucid`, which `lucid-mode` points at the dark or light file, so each program can be switched on its own:

```sh
lucid-mode zathura light   # dark, light, or off where there's an off file (zathura)
lucid-mode foot            # no mode: switch between dark and light (off goes to dark)
```

`lucid-mode` expects `extras/` at `~/.config/lucid`. Set it up once (this is handled by the Nix flake if you use that):

```sh
ln -s ~/src/lucid/extras ~/.config/lucid   # wherever your clone is
ln -s ~/src/lucid/bin/lucid-mode ~/.local/bin/lucid-mode
lucid-mode --links                         # creates the files in ~/.local/state/lucid, in dark
```

| Program | Load it with | Switching |
|---|---|---|
| foot | In `foot.ini`: `include=~/.config/lucid/foot/lucid-dark.ini`, `include=~/.config/lucid/foot/lucid-light.ini` and `include=~/.local/state/lucid/foot.ini` (foot 1.26+) | Open windows switch too |
| zathura | `ln -s ~/.local/state/lucid/zathura ~/.config/zathura/lucid` once (zathura's `include` doesn't expand `~`), then `include lucid` in `zathurarc` | Open windows reload; `off` puts zathura's own colors back. To keep pages un-recolored, put `set recolor false` after the include |
| Hyprland | In `hyprland.lua`, after your own `hl.config` calls: `local lucid = dofile(os.getenv("HOME") .. "/.local/state/lucid/hyprland.lua")`; `lucid.blue` etc. are the palette | `hyprctl reload` runs automatically |
| NeoMutt | `source ~/.local/state/lucid/neomutt.muttrc`. The colors are hex, so it needs a 24-bit terminal (in foot: `term=foot-direct`) | When NeoMutt sources the file again (e.g. from a macro) |
| Noctalia | `extras/noctalia/Lucid.json` as a color scheme; it holds both variants | Noctalia's own setting |
| Firefox | The flake's `firefox` package, or `about:debugging` → Load Temporary Add-on → `extras/firefox/manifest.json` | Follows the system's light or dark setting |

Programs that only use the terminal's 16 colors, such as `ls` and `git`, already follow foot's palette, including when foot switches variant, and need nothing.

**If a new program is added, it also needs to be added to `lucid-mode`.** I'm trying to come up with a better way of handling this so the program doesn't get super bloated, but this will do for now.

### Nix

The flake has three packages per system: `default` (the Neovim plugin), `lucid-mode`, and `firefox` (the theme as an add-on, for home-manager's `programs.firefox.profiles.<name>.extensions.packages`).
The program files are at `"${inputs.lucid}/extras"`.
With home-manager, the setup above is:

```nix
let lucid = inputs.lucid.packages.${pkgs.stdenv.hostPlatform.system}; in {
  home.file.".config/lucid".source = "${inputs.lucid}/extras";
  home.packages = [ lucid.lucid-mode ];
  # After each home-manager switch, re-point the links in ~/.local/state/lucid, keeping each program's mode
  home.activation.lucid = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${lucid.lucid-mode}/bin/lucid-mode --links
  '';
}
```

## Changing a color

1. Edit `lua/lucid/palette/dark.lua` or `lua/lucid/palette/light.lua`.
    Both use the same names, and each name does the same job in both, so a new color goes in both files.
2. Neovim: `:colorscheme lucid`.
3. Push. CI regenerates `extras/` and `docs/`. To check them locally first, run `lua build.lua`.
    - Once again, **please do not push generated files**

## Adding a program

1. Create `lua/lucid/extra/<program>.lua` returning the output path and a template:

    ```lua
    -- kitty: one file per variant
    return {
    	path = "extras/kitty/lucid-{{variant}}.conf",
    	template = [=[
    # lucid {{variant}} for kitty. Generated from lua/lucid/palette/{{variant}}.lua by lua/lucid/extra/kitty.lua.
    foreground {{fg}}
    background {{bg}}
    color0     {{color0}}
    ]=],
    }
    ```

    Where a color goes, write `{{name}}` for `#rrggbb`, `{{name.hex}}` for `rrggbb`, or `{{name.rgb}}` for `r, g, b` (for `rgba(…)` colors with transparency, as the zathura template does).
    Names are anything in the palette, plus `color0`–`color15` for the terminal colors.
   - Most programs take one variant per file. Put `{{variant}}` in the path and you get one file per palette. Inside the template, `{{variant}}` is `dark` or `light`.
   - Programs that hold both variants in one file, like Noctalia, get a path without `{{variant}}`. Inside, prefix each name with the palette: `{{dark.bg}}`, `{{light.bg.hex}}`. See `lua/lucid/extra/noctalia.lua`.
   - A module can also return a list of outputs, like `zathura.lua` does for its `lucid-off` file.
2. Add the program's name to `M.extras` in `lua/lucid/extra/init.lua`.
3. Run `lua build.lua` to check the output, then commit the module (not the output).
4. To switch it with `lucid-mode`, add it to the `name` and `target` lists and the program list in `bin/lucid-mode`, and add a line under "Tell the running program" if it can reload.

The existing modules in `lua/lucid/extra/` are short and make good starting points.

## Palette Docs

These only need to be rebuilt upon palette changes. Just exists to keep the nice colorscheme preview up to date.

```sh
lua build.lua
cd docs && xelatex lucid.tex
```

`docs/lucid.tex` draws one page per palette: it loads `colors-dark.tex`, draws the page, then loads `colors-light.tex` and draws it again.
It needs XeLaTeX with tikz, fontspec, fancyvrb and eso-pic, and uses Latin Modern Sans and Mono, which come with every TeX Live, so the page looks the same wherever it's built.
CI builds `lucid.pdf` and the PNGs above from it with `pdftoppm -r 144`.
