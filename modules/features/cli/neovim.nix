{ inputs, config, ... }:
{
  flake-file.inputs = {
    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.cli = {
    imports = [ inputs.nixvim.nixosModules.nixvim ];

    programs.nixvim = {
      enable = true;
      viAlias = true;
      vimAlias = true;
      defaultEditor = true;
      imports = [ config.flake.modules.nixvim.base ];
      nixpkgs.source = inputs.nixpkgs;
    };
  };

  flake.modules.homeManager.cli = {
    imports = [ inputs.nixvim.homeModules.nixvim ];

    programs.nixvim = {
      enable = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;
      defaultEditor = true;
      imports = [ config.flake.modules.nixvim.base ];
      nixpkgs.source = inputs.nixpkgs;
    };
  };
}
