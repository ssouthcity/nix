{
  flake.modules.homeManager.homelab =
    { pkgs, ... }:
    {
      home.packages = [ 
        pkgs.age
        pkgs.cosign
        pkgs.fluxcd
        pkgs.fluxcd-operator
        pkgs.fluxcd-operator-mcp
        pkgs.k9s
        pkgs.kind
        pkgs.kubectl
        pkgs.kubernetes-helm
        pkgs.oras
        pkgs.sops
        pkgs.talosctl
        pkgs.topf
      ];
    };
}
