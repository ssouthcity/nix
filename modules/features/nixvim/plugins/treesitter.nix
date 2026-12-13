{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.plugins.treesitter = {
      enable = true;

      settings = {
        indent.enable = true;
        incremental_selection.enable = true;
      };
    };
  };
}
