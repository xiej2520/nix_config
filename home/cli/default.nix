{ pkgs, ... }:
let
  cliPackages = with pkgs; [
    bat
    below
    bottom
    curl
    csvlens
    difftastic

    erdtree
    eza
    fd

    git
    git-lfs
    ffmpeg-full
    imagemagick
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
    fq
    gh
    jq
    msedit

    yt-dlp
  ];
in
{
  inherit cliPackages cliPackagesExtra;
}
