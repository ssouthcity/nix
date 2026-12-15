{
  flake.modules.homeManager.streaming =
    { pkgs, ... }:
    {
      programs.obs-studio = {
        enable = true;
        plugins = [
          pkgs.obs-studio-plugins.wlrobs
          pkgs.obs-studio-plugins.obs-backgroundremoval
        ];
      };
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/obs-studio"
    ];
  };
}
