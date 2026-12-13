{
  flake.modules.nixos.boot = {
    # Bootloader
    boot.loader = {
      timeout = 0;
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };

    # Boot animations
    boot.plymouth = {
      enable = true;
    };

    # Hide boot logs in favor of animation
    boot = {
      consoleLogLevel = 3;
      kernelParams = [
        "quiet"
        "udev.log_level=3"
        "systemd.show_status=auto"
      ];
    };
  };
}
