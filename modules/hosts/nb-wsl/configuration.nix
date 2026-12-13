{ inputs, self, ... }:
{
  flake.modules.nixos.nb-wsl = {
    imports = with self.modules.nixos; [
      inputs.nixos-wsl.nixosModules.default

      base
      containers
      nix-ld
      work

      # users
      southcity
    ];

    wsl.enable = true;
    wsl.defaultUser = "southcity";

    networking.hostName = "nb-wsl";

    programs.dconf.enable = true;

    system.stateVersion = "23.11";
  };
}
