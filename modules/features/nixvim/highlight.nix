let
  transparent = {
    bg = "none";
    ctermbg = "none";
  };
in
{
  flake.modules.homeManager.nixvim = {
    programs.nixvim.highlight = {
      Normal = transparent;
      NonText = transparent;
      SignColumn = transparent;
      LineNr = transparent;
      StatusLine = transparent;
    };
  };
}
