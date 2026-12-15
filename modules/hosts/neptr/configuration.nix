{ self, ... }:
{
  flake.modules.nixos.neptr = {
    imports = with self.modules.nixos; [
      ai
      audio
      base
      boot
      browser
      cli
      containers
      desktop
      gaming
      home-manager
      impermanence
      logitech
      nix-ld
      nvidia
      security
      stylix

      # users
      southcity
    ];

    # Network
    networking = {
      hostName = "neptr";
      networkmanager.enable = true;
    };

    system.stateVersion = "24.11";
  };
}
