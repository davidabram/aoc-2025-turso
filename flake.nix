{
  description = "Development environment with turso and awk";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            turso
            gawk
          ];

          shellHook = ''
            echo "Turso development environment loaded!"
            echo "Turso version: $(tursodb --version)"
            echo "awk version: $(awk --version | head -n 1)"
            echo "🎄 Happy Christmas 🎅🎁✨"
          '';
        };
      }
    );
}
