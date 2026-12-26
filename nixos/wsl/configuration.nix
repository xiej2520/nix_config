# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # You can import other NixOS modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/nixos):
    # outputs.nixosModules.example

    # Or modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd

    # You can also split up your configuration and import pieces of it here:
    # ./users.nix

    # no hardware-configuration.nix, NixOS-WSL handles filesystems and boot
  ];
  # wsl config
  wsl = {
    enable = true;
    defaultUser = "xiej";
    # startMenuLaunchers = true;
    # useWindowsDriver = true; # bridge from linux hardware.graphics to windows
  };
  # NixOS-WSL enables this by default, mesa + llvm are ~880 MB
  hardware.graphics.enable = lib.mkForce false;

  nixpkgs = {
    # normally set by hardware-configuration.nix
    hostPlatform = "x86_64-linux";
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.unstable-packages

      # You can also add overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  nix = let
    flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
  in {
    settings = {
      experimental-features = ["nix-command" "flakes"];
      # Opinionated: disable global registry
      flake-registry = "";
      # Workaround for https://github.com/NixOS/nix/issues/9574
      nix-path = config.nix.nixPath;
    };
    # Opinionated: disable channels
    channel.enable = false;
  };

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
  ];
  environment.variables.EDITOR = "vim";

  # reduce system size, man pages are kept
  documentation = {
    doc.enable = false;
    info.enable = false;
    nixos.enable = false;
  };
  programs.nano.enable = false;
  system.tools.nixos-generate-config.enable = false; # pulls in btrfs/bcachefs tools

  networking.hostName = "WSL";

  # TODO: Configure your system-wide user settings (groups, etc), add more users as needed.
  users.users = {
    xiej = {
      isNormalUser = true;
      # openssh.authorizedKeys.keys = [
      # ];
      # TODO: Be sure to add any other groups you need (such as networkmanager, audio, docker, etc)
      extraGroups = ["wheel"];
    };
  };

  # This setups a SSH server. Very important if you're setting up a headless system.
  # Feel free to remove if you don't need it.
  services.openssh = {
    enable = true;
    settings = {
      # Opinionated: forbid root login through SSH.
      PermitRootLogin = "no";
      # Opinionated: use keys only.
      # Remove if you want to SSH using passwords
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "26.11";
}
