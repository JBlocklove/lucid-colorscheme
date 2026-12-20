{
    description = "lucid colorscheme";

    inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # The files in extras/ are automatically generated with CI
    # Program themes are at "${inputs.lucid}/extras"
    outputs =
        { self, nixpkgs }:
        {
            packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
                system:
                let
                    pkgs = nixpkgs.legacyPackages.${system};
                    firefoxId = (builtins.fromJSON (builtins.readFile ./extras/firefox/manifest.json)).browser_specific_settings.gecko.id;
                in
                {
                    # The Neovim colorscheme (colors/ and lua/)
                    default = pkgs.vimUtils.buildVimPlugin {
                        pname = "lucid";
                        version = "1";
                        src = pkgs.lib.fileset.toSource {
                            root = ./.;
                            fileset = pkgs.lib.fileset.unions [ ./colors ./lua ];
                        };
                    };

                    # Theme switching
                    lucid-mode = pkgs.writeShellApplication {
                        name = "lucid-mode";
                        runtimeInputs = with pkgs; [ coreutils gnugrep procps systemd ];
                        text = builtins.readFile ./bin/lucid-mode;
                    };

                    # The Firefox theme packaged as an add-on
                    # Works with home-manager's programs.firefox.profiles.<name>.extensions.packages
                    firefox = pkgs.runCommand "lucid-firefox" {
                        nativeBuildInputs = [ pkgs.zip ];
                        passthru.addonId = firefoxId;
                    } ''
                        dir=$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}
                        mkdir -p "$dir"
                        cp ${./extras/firefox/manifest.json} manifest.json
                        zip -q "$dir/${firefoxId}.xpi" manifest.json
                    '';
                }
            );
        };
}
