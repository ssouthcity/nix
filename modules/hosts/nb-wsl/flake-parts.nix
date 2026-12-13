{ self, ... }:
{
  flake.nixosConfigurations = self.factory.mkNixos "x86_64-linux" "nb-wsl";
}
