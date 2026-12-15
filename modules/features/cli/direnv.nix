{
  flake.modules.homeManager.cli = {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/share/direnv"
    ];
  };
}
