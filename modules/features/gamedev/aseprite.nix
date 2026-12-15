{
  unfreePackages = [ "aseprite" ];

  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.aseprite ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/aseprite"
    ];
  };
}
