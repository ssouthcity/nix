let
  transparent = {
    bg = "none";
    ctermbg = "none";
  };
in
{
  flake.modules.nixvim.base = {
    highlight = {
      Normal = transparent;
      NonText = transparent;
      SignColumn = transparent;
      LineNr = transparent;
      StatusLine = transparent;
    };
  };
}
