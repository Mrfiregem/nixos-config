{
  flake.modules.nixos.grubBootloader = { pkgs, config, ... }: {
    # Use the GRUB EFI boot loader.
    boot.loader = {
      grub = {
        # Enable by default on Linux, unless systemd-boot is already enabled.
        enable = pkgs.stdenv.hostPlatform.isLinux && !config.boot.loader.systemd-boot.enable;
        device = "nodev";
        efiSupport = true;
        useOSProber = true; # Add a Windows entry when dual-booting.
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
