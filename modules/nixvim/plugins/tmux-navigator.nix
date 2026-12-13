{
  flake.modules.nixvim.base = {
    plugins.tmux-navigator = {
      enable = true;
    };
  };
}
