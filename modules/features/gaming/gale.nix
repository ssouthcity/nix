{
  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.gale ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/share/com.kesomannen.gale"
      ".config/com.kesomannen.gale"
    ];
  };
}
