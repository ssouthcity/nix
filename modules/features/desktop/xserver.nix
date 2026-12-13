{
  flake.modules.nixos.desktop = {
    services.xserver.enable = true;

    services.xserver.xkb = {
      layout = "us,no";
      variant = "altgr-intl,nodeadkeys";
      options = "grp:caps_toggle,grp_led:scroll";
    };
  };
}
