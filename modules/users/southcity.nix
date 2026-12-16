{
  self,
  lib,
  ...
}:
{
  flake.modules = lib.mkMerge [
    (self.factory.user "southcity" true)
    {
      homeManager.southcity = {
        imports = with self.modules.homeManager; [
          ai
          browser
          cli
          desktop
          gamedev
          gaming
          homelab
          office
          security
          social
          streaming
          stylix
          terminal
        ];

        home.stateVersion = "23.11";
      };
    }
  ];
}
