{
  outputs,
  pkgs,
  ...
}:
let
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 5;
        consoleMode = "auto";
      };
    };
    kernelPackages = pkgs.linuxPackages_latest;
    kernel.sysctl."kernel.sysrq" = 1; # Alt+SysRq+h
    kernel.sysctl."vm.swappiness" = 100; # equal swap and filesystem paging cost
    zswap = {
      enable = true;
      compressor = "zstd";
      maxPoolPercent = 20;
    };
  };

  hardware = {
    bluetooth = {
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
  };
  # nix run nixpkgs#brightnessctl
  # noctalia msg brightness-set 0.000005
  # sudo modprobe -r hid_multitouch && sudo modprobe hid_multitouch # to reload touchscreen and touchpad

  programs = {
    firefox.enable = true;
    dconf.enable = true;
    fish.enable = true;
    kdeconnect.enable = true;
    kde-pim.enable = false; # no akonadi, kmail, kontact, merkuro
    neovim = {
      enable = true;
      defaultEditor = true;
    };

    #steam = {
    #  enable = true;
    #  remotePlay.openFirewall = true;
    #  localNetworkGameTransfers.openFirewall = true;
    #};

    xwayland.enable = true;
    virt-manager.enable = true;
  };

  services = {
    # automatic-timezoned.enable = true;
    displayManager.enable = true;
    displayManager.defaultSession = "plasma";
    earlyoom.enable = true;
    fstrim.enable = true;
    fwupd.enable = true;
    openssh = {
      enable = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };

    # enable KDE Plasma
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;

    intel-lpmd.enable = true;
    power-profiles-daemon.enable = true;
    printing.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    udisks2.enable = true;
    upower.enable = true;
  };

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ]; # all keyboards
      settings = {
        main.rightcontrol = "sysrq"; # print in Linux
        # Mac-like shortcuts with left Alt instead of Cmd.
        alt = {
          a = "C-a"; # select all
          # C-insert copy and S-insert paste work in terminals.
          # Don't map S-delete for cut, it's permanent delete in dolphin.
          c = "C-insert";
          v = "S-insert";
          x = "C-x";
          z = "C-z"; # undo
        };
        "alt+shift".z = "C-S-z"; # redo
      };
    };
  };

  services.syncthing = {
    enable = true;
    dataDir = "/home/xiej/Syncthing";
    openDefaultPorts = true;
    configDir = "/home/xiej/.config/syncthing";
    user = "xiej";
  };

  networking = {
    hostName = "FW13PRO";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedUDPPorts = [ 4242 ];
      trustedInterfaces = [
        "virbr0" # virt-manager
      ];
    };
  };

in
{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
    outputs.nixosModules.niri
    outputs.nixosModules.noctalia
  ];

  nix.settings = {
    # STOP OOM
    cores = 16;
    max-jobs = 4;
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
    };

    overlays = [
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.unstable-packages
    ];
  };

  inherit boot;
  inherit hardware;
  inherit programs;
  inherit services;
  inherit networking;

  environment.systemPackages = with pkgs; [
    gparted # on niri: sudo -E gparted
    (python3.withPackages (
      python-pkgs: with python-pkgs; [
        matplotlib
        numpy
        pandas
        polars
        requests
      ]
    ))
  ];
  environment.variables.EDITOR = "nvim";

  # github.com/NixOS/nixpkgs/issues/409986
  environment.etc."xdg/menus/applications.menu".source = pkgs.runCommand "applications.menu" { } ''
    cp ${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu $out
  '';

  # Make libinput recognize keyd as an internal keyboard and work with palm rejection.
  # https://wiki.nixos.org/wiki/Keyd, https://github.com/rvaiya/keyd/issues/723
  environment.etc."libinput/local-overrides.quirks".text = ''
    [Serial Keyboards]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';

  security.rtkit.enable = true;

  # reduce grace period for stopping system services
  systemd.settings.Manager.DefaultTimeoutStopSec = "30s";

  # xdg.portal.wlr.enable = true;
  swapDevices = [
    {
      device = "/swapfile";
      size = 32 * 1024;
    }
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  users.groups.libvirtd.members = [ "xiej" ];
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  users.users = {
    xiej = {
      isNormalUser = true;
      # openssh.authorizedKeys.keys = [ ];
      extraGroups = [
        "kvm"
        "networkmanager"
        "wheel"
      ];
    };
  };

  # https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion
  # https://nixos.org/manual/nixos/stable/release-notes
  system.stateVersion = "26.11"; # Did you read the comment?
}
