{
  flake.modules.homeManager.office = { pkgs, ... }: {
    home.packages = [
      pkgs.libreoffice
    ];
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/libreoffice"
    ];
  };
}
