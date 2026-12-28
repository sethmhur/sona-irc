# sona-irc as a flake: nix build, nix run, nix develop.
#
# The package itself is package.nix. This file only pins nixpkgs and
# wires it up, so the program builds the same way anywhere:
#   nix build
#   ./result/bin/sona-irc --self-test
{
  description = "sona-irc: IRC in a window made for screen readers";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          sona-irc = pkgs.callPackage ./package.nix { };
        in
        {
          inherit sona-irc;
          default = sona-irc;
        });

      devShells = forAllSystems (system:
        let pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            inputsFrom = [ self.packages.${system}.default ];
          };
        });
    };
}
