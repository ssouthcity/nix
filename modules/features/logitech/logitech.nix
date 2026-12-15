{
  flake.modules.nixos.logitech = {
    hardware.logitech.wireless.enable = true;
    programs.solaar.enable = true;
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/solaar"
    ];
  };
}
