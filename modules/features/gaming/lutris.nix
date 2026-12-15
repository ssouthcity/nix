{
  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      programs.lutris = {
        enable = true;
        winePackages = [
          pkgs.wineWow64Packages.full
          pkgs.winetricks
        ];
      };
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/lutris"
      ".local/share/lutris"
      "Games"
    ];
  };
}
