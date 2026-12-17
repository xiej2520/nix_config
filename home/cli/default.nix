{ pkgs, ... }:
let
  cliPackages = with pkgs; [
    bat
    below
    bottom
    curl
    difftastic

    dust
    erdtree
    eza
    fd

    git
    git-lfs
    iperf
    unstable.jujutsu

    nh
    nixd
    nixfmt

    ripgrep
    unrar
    unzip
    wget

    zellij
  ];

  cliPackagesExtra = with pkgs; [
    #awscli2
    binsider
    chafa
    csvlens
    fq
    gh
    jq
    msedit

    ffmpeg-full
    imagemagick
    yt-dlp
  ];
in
{
  inherit cliPackages cliPackagesExtra;
}
