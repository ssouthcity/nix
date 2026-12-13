{ inputs, config, ... }:
let
  nixvimOptions = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    defaultEditor = true;
    wrapRc = true;
    imports = [ config.flake.modules.nixvim.base ];
    nixpkgs.source = inputs.nixpkgs;
  };
in 
{
  flake-file.inputs = {
    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.cli = {
    imports = [ inputs.nixvim.nixosModules.nixvim ];

    programs.nixvim = nixvimOptions;
  };

  flake.modules.homeManager.cli = {
    imports = [ inputs.nixvim.homeModules.nixvim ];

    programs.nixvim = nixvimOptions // {
      vimdiffAlias = true;
    };
  };
}
