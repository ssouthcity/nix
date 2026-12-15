{
  flake.modules.nixos.security = {
    security.sudo.extraConfig = ''
      Defaults lecture = never
    '';
  };
}
