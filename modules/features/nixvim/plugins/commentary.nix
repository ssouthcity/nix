{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.plugins.commentary = {
      enable = true;
    };
  };
}
