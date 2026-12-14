let
  pinnedTerraformOverlay = final: prev: {
    terraform = prev.terraform.overrideAttrs (_: {
      version = "1.12.0";
      src = final.fetchFromGitHub {
        owner = "hashicorp";
        repo = "terraform";
        rev = "v1.12.0";
        hash = "sha256-+EjsKl13kx3uJ50TrZIJLrvf4RBWDJsp1PD1dwtP6XA=";
      };
      vendorHash = "sha256-dqikpLQSV1awZP8c79QWBsxVgBoQsyWwcR6O3v+/sX4=";
      patches = [ ];
    });
  };
in
{
  unfreePackages = [ "terraform" ];

  flake.modules.nixos.work = {
    nixpkgs.overlays = [ pinnedTerraformOverlay ];
  };

  flake.modules.homeManager.work =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.terraform
        (pkgs.azure-cli.withExtensions [
          pkgs.azure-cli.extensions.amg
          pkgs.azure-cli.extensions.monitor-control-service
        ])
      ];
    };
}
