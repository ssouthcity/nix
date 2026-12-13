{ inputs, self, ... }:
{
  flake.nixosConfigurations.nb-wsl = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = with self.modules.nixos; [
      nbConfiguration

      base
      containers
    ];
  };

  flake.modules.nixos.nbConfiguration =
    { pkgs, ... }:
    {
      imports = [
        inputs.nixos-wsl.nixosModules.default
      ];

      wsl.enable = true;
      wsl.defaultUser = "southcity";

      networking.hostName = "nb-wsl";

      environment.systemPackages = [
        pkgs.home-manager
      ];

      programs.nix-ld = {
        enable = true;
        libraries = [ pkgs.icu ];
      };

      programs.dconf.enable = true;

      system.stateVersion = "23.11";
    };
}
