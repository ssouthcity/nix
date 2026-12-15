{
  flake.modules.nixos.desktop = {
    services.hardware.openrgb = {
      enable = true;
      startupProfile = "default.orp";
      server.port = 6742;
    };

    networking.firewall.allowedTCPPorts = [ 6742 ];
  };

  flake.modules.nixos.impermanence = {
    environment.persistence."/persist".directories = [
      "/var/lib/OpenRGB"
    ];
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/OpenRGB"
    ];
  };
}
