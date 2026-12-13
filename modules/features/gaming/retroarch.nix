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
}
