{
  unfreePackages = [ "artix-games-launcher" ];

  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.artix-games-launcher ];
    };
}
