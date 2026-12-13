{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.globals = {
      mapleader = " ";
      maplocalleader = " ";
    };
  };
}
