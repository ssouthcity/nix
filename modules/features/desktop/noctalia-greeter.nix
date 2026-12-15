{ inputs, ... }:
{
  flake-file.inputs = {
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";
    noctalia-greeter.inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.desktop = {
    imports = [
      inputs.noctalia-greeter.nixosModules.default
    ];

    services.displayManager.noctalia-greeter = {
      enable = true;
    };
  };

  flake.modules.nixos.impermanence = {
    environment.persistence."/persist".directories = [
      "/var/lib/noctalia-greeter"
    ];
  };
}
