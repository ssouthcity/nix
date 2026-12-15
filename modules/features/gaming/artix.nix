{
  unfreePackages = [ "artix-games-launcher" ];

  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.artix-games-launcher ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/Artix Game Launcher"
    ];
  };
}
