{
  unfreePackages = [
    "steam"
    "steam-original"
    "steam-unwrapped"
    "steam-run"
  ];

  flake.modules.nixos.gaming = {
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/share/Steam"
      ".steam"
    ];
  };
}
