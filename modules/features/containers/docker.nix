{
  flake.modules.nixos.containers = {
    virtualisation.docker = {
      enable = true;
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
  };

  flake.modules.nixos.impermanence = {
    environment.persistence."/persist".directories = [
      "/var/lib/docker"
    ];
  };

  flake.modules.homeManager.impermanence = {
    home.persistence."/persist".directories = [
      ".local/share/docker"
    ];
  };
}
