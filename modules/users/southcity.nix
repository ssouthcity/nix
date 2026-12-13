{ inputs, self, ... }:
{
  flake.homeConfigurations."southcity" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
    modules = with self.modules.homeManager; [
      personalConfiguration

      ai
      base
      browser
      cli
      desktop
      gamedev
      gaming
      homelab
      nixvim
      office
      social
      streaming
      stylix
      terminal
    ];
  };

  flake.homeConfigurations."southcity@nb-wsl" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
    modules = with self.modules.homeManager; [
      workConfiguration

      ai
      base
      cli
      nixvim
      stylix
      work
    ];
  };

  flake.modules.homeManager.personalConfiguration = {
    home.username = "southcity";
    home.homeDirectory = "/home/southcity";

    home.stateVersion = "23.11";
  };

  flake.modules.homeManager.workConfiguration = {
    home.username = "southcity";
    home.homeDirectory = "/home/southcity";

    home.sessionVariables.BROWSER = "wslview";

    home.stateVersion = "23.11";
  };
}
