{
  flake.modules.nixos.security = {
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;
    programs.seahorse.enable = true;
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      {
        directory = ".local/share/keyrings";
        mode = "0700";
      }
    ];
  };
}
