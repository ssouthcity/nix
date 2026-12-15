{
  unfreePackages = [
    "discord-canary"
    "discord-canary-unwrapped"
  ];

  flake.modules.homeManager.social =
    { pkgs, ... }:
    let
      discordPkg = pkgs.discord-canary;
    in
    {
      programs.discord = {
        enable = true;
        package = discordPkg;
        configName = builtins.replaceStrings [ "-" ] [ "" ] discordPkg.pname;
        settings = {
          SKIP_HOST_UPDATE = true;
        };
      };

      xdg.autostart = {
        enable = true;
        entries = [
          "${discordPkg}/share/applications/${discordPkg.pname}.desktop"
        ];
      };
    };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".config/discord"
    ];
  };
}
