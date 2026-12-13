{
  unfreePackages = [
    "discord"
    "discord-unwrapped"
  ];

  flake.modules.homeManager.social =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.discord
      ];

      xdg.autostart = {
        enable = true;
        entries = [
          "${pkgs.discord}/share/applications/discord.desktop"
        ];
      };
    };
}
