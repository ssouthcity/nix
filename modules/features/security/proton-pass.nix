{
  flake.modules.homeManager.security = { pkgs, ... }: {
    home.packages = [pkgs.proton-pass-cli];

    home.sessionVariables = {
      PROTON_PASS_KEY_PROVIDER = "keyring";
      PROTON_PASS_LINUX_KEYRING = "dbus";
    };
  };
}
