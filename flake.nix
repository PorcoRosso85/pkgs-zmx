{
  description = "zmx packaged as a tiny flake (overlay + package)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system);
    in {
      overlays.default = final: prev: {
        zmx = final.callPackage ./zmx.nix { };
      };

      packages = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; overlays = [ self.overlays.default ]; };
        in { zmx = pkgs.zmx; default = pkgs.zmx; }
      );
    };
}
