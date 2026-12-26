# home-manager configuration file, replaces ~/.config/nixpkgs/home.nix
{
  lib,
  pkgs,
  ...
}:
let
  cli = import ../cli { inherit pkgs; };

  dotfiles = /home/xiej/nix_config/home/dotfiles;
in
{
  imports = [
    ../common.nix
  ];

  _module.args = {
    inherit dotfiles;
  };

  home.stateVersion = "26.11";

  home.packages = cli.cliPackages;

  # don't include every locale to save space
  i18n.glibcLocales = pkgs.glibcLocales.override {
    allLocales = false;
    locales = [
      "C.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
    ];
  };

  programs.neovim.extraPackages = lib.mkForce [
    pkgs.gcc # for tree-sitter
    pkgs.tree-sitter
  ];

  programs.vscode.enable = lib.mkForce false;
  programs.alacritty.enable = lib.mkForce false;
}
