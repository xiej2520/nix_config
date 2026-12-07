# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
  # inputs,
  # outputs,
  # lib,
  config,
  pkgs,
  ...
}:
let
  cli = import ../cli { inherit pkgs; };
  desktop = import ../desktop { inherit pkgs; };

  dotfiles = /home/xiej/nix_config/home/dotfiles;
  symlink = name: config.lib.file.mkOutOfStoreSymlink (dotfiles + name);

  # set "dev.containers.dockerPath": "podman-remote-vscode" in vscode settings.json,
  # (podman.socket is enabled by default via virtualisation.podman)
  podmanRemote = pkgs.writeShellScriptBin "podman-remote-vscode" ''
    exec podman \
      --remote \
      --url "unix://$XDG_RUNTIME_DIR/podman/podman.sock" \
      "$@"
  '';
in
{
  # You can import other home-manager modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/home-manager):
    # outputs.homeManagerModules.example

    # Or modules exported from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModules.default

    # You can also split up your configuration and import pieces of it here:
    ../common.nix
  ];
  _module.args = {
    inherit dotfiles;
  };

  nixpkgs = {
    config = {
      android_sdk.accept_license = true;
    };
  };

  home.stateVersion = "26.11";

  home.packages =
    cli.cliPackages
    ++ cli.cliPackagesExtra
    ++ desktop.desktopPackages
    ++ desktop.desktopPlusPackages
    ++ desktop.kdeConfigPackages
    ++ desktop.devPackages
    ++ desktop.devPlusPackages
    ++ desktop.gamePackages
    ++ desktop.fontPackages
    ++ desktop.minecraftPackages
    ++ desktop.miscPackages
    ++ (with pkgs; [
      podmanRemote
      #vscodium-fhs
    ]);

  programs.zed-editor = {
    enable = true;
    package = pkgs.unstable.zed-editor;
    # launch zed . from a nix develop to use project-specific language servers
    extraPackages = with pkgs; [
      nil
      nixd
      nixfmt
      rust-analyzer
      jdt-language-server
    ];
  };

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
    extraPackages = epkgs: [
      epkgs.nix-mode
      epkgs.nixfmt
      epkgs.vterm
      epkgs.treesit-grammars.with-all-grammars
    ];
  };
  home.file.".config/emacs/init.el".source = symlink /emacs_basic/init.el;
  home.file.".config/emacs/prismatic-pink-theme.el".source = symlink /emacs_basic/prismatic-pink-theme.el;

  programs.java = {
    enable = true;
    package = pkgs.zulu25.override {
      # https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3325887652
      enableJavaFX = true;
    };
  };

  xdg.enable = true;
}
