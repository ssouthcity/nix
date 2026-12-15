{
  flake.modules.homeManager.gaming =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.prismlauncher ];
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/share/PrismLauncher"
    ];
  };
}
