{
  flake.overlays.default = _final: prev: {
    topf = prev.callPackage ../packages/topf.nix { };
  };

  perSystem =
    { pkgs, ... }:
    {
      packages = {
        topf = pkgs.callPackage ../packages/topf.nix { };
      };
    };
}
