# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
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
    dust
    erdtree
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

  programs.firefox = {
    preferencesStatus = "default";
    preferences = {
      "browser.toolbars.bookmarks.visibility" = "always";
      "browser.uidensity" = 1; # compact
      "layout.css.prefers-color-scheme.content-override" = 0; # dark theme
      "sidebar.verticalTabs" = true;
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true; # enable userChrome.css

      "widget.gtk.overlay-scrollbars.enabled" = false; # always show scrollbars
      "widget.gtk.rounded-bottom-corners.enabled" = false;
      "widget.non-native-theme.scrollbar.size.override" = 20;
      "widget.non-native-theme.scrollbar.style" = 4; # square

      "browser.tabs.insertAfterCurrent" = true;
      "browser.tabs.unloadOnLowMemory" = true;
      "general.autoScroll" = true;
      "ui.context_menus.after_mouseup" = true; # don't click menu item on right click release

      "browser.download.useDownloadDir" = false; # ask where to save
      "browser.ml.chat.menu" = false;
      "devtools.toolbox.host" = "right";
      "extensions.formautofill.creditCards.enabled" = false;
      "signon.autofillForms" = false;
    };
    # not allowed in preferences
    autoConfig = ''
      defaultPref("findbar.highlightAll", true);
      defaultPref("middlemouse.paste", false);
      defaultPref("font.name.monospace.x-western", "iMWritingMono Nerd Font");
      defaultPref("font.name.sans-serif.x-western", "Lexend Deca");
      defaultPref("font.name.serif.x-western", "Lexend Deca");
      defaultPref("font.name-list.emoji", "Twitter Color Emoji, Blobmoji, Noto Color Emoji, Twemoji Mozilla");
    '';
  };

  # log in once with `sudo tailscale up`
  services.tailscale.enable = true;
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
