{
  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.blender ];
    };
}
