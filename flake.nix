{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {self, flake-utils, nixpkgs}@inputs:
    flake-utils.lib.eachDefaultSystem (system: let pkgs = (import (inputs.nixpkgs) { inherit system; }); in {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          nodejs_24
          libgcc
          go
          pnpm
		      delve
        ];
      };
    });
}
