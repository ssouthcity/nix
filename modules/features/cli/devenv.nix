{
  flake.modules.homeManager.cli =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.devenv
      ];
    };
}
