{
  flake.modules.nixos.browser = {
    programs.firefox.enable = true;
  };

  flake.modules.homeManager.browser = { config, ... }: {
    programs.firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";

      profiles.default = { };
    };

    stylix.targets.firefox.profileNames = [ "default" ];
  };
}
