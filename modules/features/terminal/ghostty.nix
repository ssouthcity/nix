{
  flake.modules.homeManager.terminal = {
    programs.ghostty = {
      enable = true;
      settings = {
        window-padding-x = 8;
        window-padding-y = 8;
      };
    };

    home.sessionVariables.TERM = "ghostty";
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/state/ghostty"
    ];
  };
}
