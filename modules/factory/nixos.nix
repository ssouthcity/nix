{
  inputs,
  ...
}:
{
  config.flake.factory.mkNixos = system: name: {
    ${name} = inputs.nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        inputs.self.modules.nixos.${name}
        { networking.hostName = name; }
      ];
    };
  };
}
