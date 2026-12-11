{
  description = "Official TypeScript/JavaScript SDK for Yily, a self-hosted secret management server.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        name = "yily-sdk-js";

        # Tools available in `nix develop`.
        devPkgs = with pkgs; [
          nodejs_24
          just
        ];
      in
      {
        # `nix fmt` formats every Nix file (nixfmt via treefmt).
        formatter = pkgs.nixfmt-tree;
        # `nix develop` provides the Node.js toolchain and the build tools.
        devShells.default = pkgs.mkShell {
          buildInputs = devPkgs;
          shellHook = ''
            export npm_config_cache="$PWD/.npm-cache"
            echo "welcome to the ${name} dev shell!"
          '';
        };
      }
    );
}
