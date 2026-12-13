{
  flake.modules.homeManager.cli = {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
