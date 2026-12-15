{
  flake.modules.homeManager.cli = {
    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          name = "Stian Sørby";
          email = "51554341+ssouthcity@users.noreply.github.com";
        };
      };
    };
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/jj"
    ];
  };
}
