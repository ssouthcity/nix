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
          base
          browser
          cli
          desktop
          gamedev
          gaming
          homelab
          office
          social
          streaming
          stylix
          terminal
          work
        ];

        home.stateVersion = "23.11";
      };
    }
  ];
}
