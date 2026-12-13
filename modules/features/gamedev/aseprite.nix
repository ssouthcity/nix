{
  unfreePackages = [ "aseprite" ];

  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.aseprite ];
    };
}
