{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.plugins.vim-surround = {
      enable = true;
    };
  };
}
