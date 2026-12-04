{
  ...
}:
{
  ### services (programs in background):

  # this setups a ssh server. very important if you're setting up a headless system.
  # feel free to remove if you don't need it.
  services.openssh = {
    enable = true;
    settings = {
      # opinionated: forbid root login through ssh.
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # enable KDE Plasma
  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = "true";
      };
      Policy = {
        AutoEnable = "true";
      };
    };
  };

  hardware.graphics = {
    # includes OpenGL, Vulkan, VA-API drivers
    enable = true;
    enable32Bit = true;
  };

  services.earlyoom.enable = true;

  services.flatpak.enable = true;

  # services.onedrive.enable = true;

  # enable cups to print documents
  services.printing.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # if you want to use jack applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # enable touchpad support (enabled default in most desktopmanager).
  # services.xserver.libinput.enable = true;

  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;
  };

  services.syncthing = {
    enable = true;
    dataDir = "/home/xiej/Syncthing";
    openDefaultPorts = true;
    configDir = "/home/xiej/.config/syncthing";
    user = "xiej";
  };

  # reduce grace period for stopping system services
  systemd.settings.Manager.DefaultTimeoutStopSec = "30s";
}
