{
  config,
  dotfiles,
  lib,
  outputs,
  pkgs,
  ...
}:
let
  # lib.mkDefault value  # low-priority fallback
  # lib.mkForce value    # force this value
  # lib.mkBefore value   # prepend to a list
  # lib.mkAfter value    # append to a list
  #symlink = lib.mkDefault (name: config.lib.file.mkOutOfStoreSymlink /home/xiej/nix_config/home/dotfiles + name);
  symlink = path: config.lib.file.mkOutOfStoreSymlink (dotfiles + path);
in
{
  imports = [
    # modules from this flake: modules/home-manager

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    # You can also split up your configuration and import pieces of it here:
    # ./nvim.nix
  ];

  nixpkgs = {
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
    config = {
      allowUnfree = true;
    };
  };

  home = {
    username = "xiej";
    homeDirectory = "/home/xiej";
  };

  programs.home-manager.enable = true;

  programs.vscode = {
    enable = true;
    #package = pkgs.unstable.vscode.fhs;
    package =
      lib.mkDefault
        (pkgs.vscode.override {
          # fix for Chromium wp_color_manager_v1 bug for Plasma Wayland shifting colors #1E1E22 -> #232327
          # https://old.reddit.com/r/kde/comments/1ujflin/wrong_colors_in_electron_apps_on_wayland/
          # https://issues.chromium.org/issues/511734558
          commandLineArgs = "--disable-features=WaylandWpColorManagerV1";
        }).fhs;
  };

  programs.bash = {
    enable = true;
    historyControl = [ "ignoredups" ];
    initExtra = ''
      export PS1="''${PS1//\\u/\$SHLVL:\\u}"
      export PYTHONSTARTUP=~/.config/startup.py
    '';
  };

  programs.fish = {
    enable = true;
    plugins = [
      #{ name = "z"; src = pkgs.fishPlugins.z.src; }
      # tide configure --auto --style=Lean --prompt_colors='True color' --show_time=No --lean_prompt_height='One line' --prompt_spacing=Compact --icons='Few icons' --transient=No
      {
        name = "tide";
        src = pkgs.fishPlugins.tide.src;
      }
      {
        name = "pisces";
        src = pkgs.fishPlugins.pisces.src;
      }
    ];
  };
  programs.fzf.enable = true; # https://andrew-quinn.me/fzf/

  programs.alacritty.enable = true;
  xdg.configFile."alacritty".source = symlink /alacritty;

  programs.zellij.enable = true;
  xdg.configFile."zellij".source = symlink /zellij;

  xdg.configFile."yakuakerc".source = symlink /kde/yakuakerc;
  xdg.dataFile."konsole".source = symlink /kde/konsole;
  xdg.dataFile."color-schemes/KlassyDarkCustom.colors".source = symlink /kde/KlassyDarkCustom.colors;
  xdg.configFile."klassy/klassyrc".source = symlink /kde/klassyrc;
  xdg.configFile."dolphinrc".source = symlink /kde/dolphinrc;

  home.file.".config/startup.py".source = symlink /startup.py;

  #programs.git = {
  #  enable = true;
  #  userEmail = "jackyxie2520@outlook.com";
  #  userName = "xiej2520";
  #};
  home.file.".gitconfig".source = symlink /.gitconfig;
  home.file.".gitignore".source = symlink /.gitignore;
  home.file.".config/jj/config.toml".source = symlink /jj_config.toml;

  programs.neovim = {
    enable = true;
    extraPackages = [
      pkgs.gcc # for tree-sitter
      pkgs.rust-analyzer # fallback, LSPs in project shells take precedence
      pkgs.tree-sitter
    ];
    sideloadInitLua = true;
  };
  # symlink configuration, use git subtree since submodules won't get copied
  home.file.".config/nvim".source = symlink /nvim_config/nvim;

  #home.file.".config/emacs/init.el".source = symlink /emacs_basic/init.el;
  #home.file.".config/emacs/prismatic-pink-theme.el".source = symlink /emacs_basic/prismatic-pink-theme.el;
  home.file.".config/doom/config.el".source = symlink /doom/config.el;
  home.file.".config/doom/init.el".source = symlink /doom/init.el;
  home.file.".config/doom/packages.el".source = symlink /doom/packages.el;
  home.file.".config/doom/themes/prismatic-pink-theme.el".source = symlink /emacs_basic/prismatic-pink-theme.el;

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        emoji = [ "twitter-color-emoji" ];
        #monospace = [ "iMWritingMono Nerd Font" ];
        monospace = [ "IosevkaLegible" "Symbols Nerd Font Mono"];
        sansSerif = [ "Lexend Deca" ];
      };
    };
  };

  # check ~/.config/mimeapps.list
  # xdg.mimeApps = {
  #   enable = true;
  #   defaultApplications = {
  #     "inode/directory" = "org.kde.dolphin.desktop";
  #   };
  # };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
  # reduce grace period for stopping user units
  systemd.user.settings.Manager.DefaultTimeoutStopSec = "15s";
}
