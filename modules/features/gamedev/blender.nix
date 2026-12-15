{
  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.blender ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/blender"
    ];
  };
}
