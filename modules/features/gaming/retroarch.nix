{
  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.retroarch.withCores (cores: [
          cores.desmume
        ]))
      ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/retroarch"
    ];
  };
}
