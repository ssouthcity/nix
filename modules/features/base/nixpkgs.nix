{ 
  config,
  lib,
  self,
  ... 
}:
let
  unfree = config.unfreePackages;
in
{
  options.unfreePackages = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "List of unfree package names to allow";
  };

  config = {
    flake.modules.nixos.base = { lib, ... }: {
      nixpkgs.config.allowUnfreePredicate =
        pkg: builtins.elem (lib.getName pkg) unfree;

      nixpkgs.overlays = [ self.overlays.default ];
    };
  };
}
