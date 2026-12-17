{ ... }:
{
  ### Bootloader.
  # nixos-rebuild switch --install-bootloader

  #boot.loader.systemd-boot.enable = true;
  # systemd-boot needs Windows \EFI\Microsoft\Boot\bootmgfw.efi on the same drive
  # else windows can't boot... just use grub
  boot.loader = {
    systemd-boot.enable = false;
    grub = {
      configurationLimit = 5;
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
    };
    efi.canTouchEfiVariables = true;
    #efi.efiSysMountPoint = "/boot";
    timeout = 30;
  };
  boot.zswap = {
    enable = true;
    compressor = "zstd";
    maxPoolPercent = 20;
  };
  boot.supportedFilesystems = [ "ntfs" ];
}
