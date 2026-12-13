{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.plugins.gitsigns = {
      enable = true;
    };
  };
}
