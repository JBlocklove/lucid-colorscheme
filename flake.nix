{
    description = "lucid colorscheme";

    inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    outputs =
        { self, nixpkgs }:
        let

            firefoxId = (builtins.fromJSON (builtins.readFile ./extras/firefox/manifest.json)).browser_specific_settings.gecko.id;

            build = pkgs: {
                # Firefox package build
                firefox = pkgs.runCommand "lucid-firefox" {
                    nativeBuildInputs = [ pkgs.zip ];
                    passthru.addonId = firefoxId;
                } ''
                    dir=$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}
                    mkdir -p "$dir"
                    cp ${./extras/firefox/manifest.json} manifest.json
                    zip -q "$dir/${firefoxId}.xpi" manifest.json
                '';

                # The Neovim colorscheme (colors/ and lua/)
                nvim = pkgs.vimUtils.buildVimPlugin {
                    pname = "lucid";
                    version = "1";
                    src = pkgs.lib.fileset.toSource {
                        root = ./.;
                        fileset = pkgs.lib.fileset.unions [ ./colors ./lua ];
                    };
                };

                lucid-mode = pkgs.writeShellApplication {
                    name = "lucid-mode";
                    runtimeInputs = with pkgs; [ coreutils gnugrep procps systemd ];
                    text = builtins.readFile ./bin/lucid-mode;
                };
            };
        in
            {
            packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
                system: build nixpkgs.legacyPackages.${system}
            );

            # Links ~/.config/lucid, puts lucid-mode on PATH and creates switchable links in ~/.local/state/lucid
            # Set up specifically to work with my home manager configuration, which is probably non-standard
            homeManagerModules.default =
                { pkgs, lib, ... }:
                let
                    lucid = build pkgs;
                in
                    {
                    home.file.".config/lucid".source = ./extras;
                    home.packages = [ lucid.lucid-mode ];
                    home.activation.lucid = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
            run ${lucid.lucid-mode}/bin/lucid-mode --links
                    '';
                };
        };
}
