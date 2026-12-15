{ self, ... }:
{
  config.flake.factory.user = username: isAdmin: {
    nixos."${username}" = { lib, pkgs, ... }: {
      users.users."${username}" = {
        isNormalUser = true;
        home = "/home/${username}";
        password = "Pingvin1Gunther!";
        extraGroups = lib.optionals isAdmin [
          "wheel"
        ];
        shell = pkgs.bash;
      };

      home-manager.users."${username}" = {
        imports = [
          self.modules.homeManager."${username}"
        ];
      };
    };

    homeManager."${username}" = {
      home.username = "${username}";
    };
  };
}
