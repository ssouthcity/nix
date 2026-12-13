{
  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      allowedUnfreePackages = [ "aseprite" ];

      home.packages = [ pkgs.aseprite ];
    };
}
