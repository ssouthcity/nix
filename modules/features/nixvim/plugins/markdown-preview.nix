{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.plugins.markdown-preview = {
      enable = true;
    };
  };
}
