{
  description = "Javadocset";

  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
      (flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in {
          devShells = with pkgs; {
            default = mkShell {
              buildInputs = [
                # Git / Source Control
                git
                git-machete

                # Terminal Utilities
                zsh
                starship
                tmux
                ripgrep

                # Editor Support
                neovim
                nil
              ];
            };
          };

          packages = with pkgs; rec {
            javadocset = stdenv.mkDerivation {
              name = "javadocset";
              src = fetchzip {
                url = "https://kapeli.com/javadocset.zip";
                hash = "sha256-bC9bBGO7bVFzh6jeiAEswkFxcjTFZnzR9kCHBXYh308=";
              };
              installPhase = ''
                mkdir -p $out/bin
                cp javadocset $out/bin
              '';
            };
            default = javadocset;
          };
        }
      ));
}
