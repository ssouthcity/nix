{ inputs, ... }:
{
  flake-file.inputs = {
    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.homeManager.nixvim = {
    imports = [
      inputs.nixvim.homeModules.default
    ];

    programs.nixvim = {
      enable = true;

      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;

      defaultEditor = true;

      nixpkgs.source = inputs.nixpkgs;
    };
  };
}
