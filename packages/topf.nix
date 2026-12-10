{ pkgs, ... }:
pkgs.buildGoModule {
  pname = "topf";
  version = "0.6.2";
  src = pkgs.fetchFromGitHub {
    owner = "postfinance";
    repo = "topf";
    rev = "v0.6.2";
    sha256 = "sha256-frUyZtpA0iyFwHxlN5SqZ0WFfU4sMalmdkHtulg+B3I=";
  };
  vendorHash = "sha256-VLZLPM1/a1Lf5ggk4pwB/AL+Drrdfmm3f9DYjvpBKcA=";
  nativeCheckInputs = [
    pkgs.age
    pkgs.sops
    pkgs.vals
  ];
}
