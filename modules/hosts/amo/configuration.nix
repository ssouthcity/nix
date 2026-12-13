{ inputs, self, ... }:
{
  flake.modules.nixos.amo = {
    imports = with self.modules.nixos; [
      inputs.nixos-hardware.modules.nixos.lenovo-legion-15ach6h

      audio
      base
      boot
      browser
      cli
      desktop
      gaming
      home-manager
      logitech
      networking
      nvidia
      security
      stylix

      # users
      southcity
    ];

    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    system.stateVersion = "26.05";
  };
}
