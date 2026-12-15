{
  flake.modules.homeManager.gamedev =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.ldtk
      ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/LDtk"
    ];
  };
}
