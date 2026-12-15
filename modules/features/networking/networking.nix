{
  flake.modules.nixos.networking = {
    networking = {
      networkmanager.enable = true;
    };
  };

  flake.modules.nixos.impermanence = {
    environment.persistence."/persist".directories = [
      "/etc/NetworkManager/system-connections"
    ];
  };
}
