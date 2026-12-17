# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/nixos):
    # outputs.nixosModules.example

    # Or modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd

    # You can also split up your configuration and import pieces of it here:
    # ./users.nix
  ];

  nix =
    #let
    #  flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    #in
    {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        # Opinionated: disable global registry
        flake-registry = "";
        # Workaround for https://github.com/NixOS/nix/issues/9574
        nix-path = config.nix.nixPath;
      };
      channel.enable = false;

      # Opinionated: make flake registry and nix path match flake inputs (also includes all flake inputs)
      #registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
      #nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
      # Add nixpkgs-unstable to registry, allowing nixpkgs-unstable#foo.
      # Use github:nixos/nixpkgs/nixos-unstable#foo to get latest, instead of last switch.
      registry.nixpkgs-unstable.flake = inputs.nixpkgs-unstable;
    };

  # Limit memory for builds to avoid OOM desktop freeze.
  # Root builds (`sudo nixos-rebuild`) don't use the daemon and aren't affected.
  systemd.services.nix-daemon.serviceConfig = {
    MemoryHigh = "50%";
    MemoryMax = "70%";
    MemorySwapMax = "8G";
    OOMPolicy = "continue";
  };

  environment.systemPackages = with pkgs; [
    bat
    bottom
    curl
    difftastic
    eza
    fd
    git
    lsof
    ripgrep
    tree
    vim-full
    wget
  ];

  # fallback if home fonts isn't set
  fonts = {
    fontconfig.defaultFonts = {
      emoji = [ "Blobmoji" ];
      #emoji = [ "Twitter Color Emoji" ];
      monospace = [
        "IosevkaLegible"
        "Symbols Nerd Font Mono"
      ];
      sansSerif = [ "Lexend Deca" ];
    };
    packages = with pkgs; [
      iosevka-legible
      lexend
      monocraft
      nerd-fonts.symbols-only
      noto-fonts-emoji-blob-bin
      twitter-color-emoji
    ];
  };

  time.timeZone = "America/Chicago";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };
}
