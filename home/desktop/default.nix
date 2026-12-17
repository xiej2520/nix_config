{ pkgs, ... }:
let
  desktopPackages = with pkgs; [
    unstable.discord
    gimp
    handbrake
    kdePackages.kolourpaint

    kdePackages.kclock
    #kdePackages.kimageformats # tga doesn't work?
    kdePackages.yakuake

    lan-mouse
    mission-center
    onedrivegui
    qdirstat

    mpv
    spotify
    transmission_4-qt
    vlc

    wineWow64Packages.full
    wl-clipboard-rs
  ];

  # included with plasma6.nix
  kdeBaseDesktopPackages = with pkgs; [
    kdePackages.ark
    kdePackages.dolphin
    kdePackages.elisa
    kdePackages.gwenview
    kdePackages.okular
    kdePackages.spectacle
  ];

  desktopPlusPackages = with pkgs; [
    google-chrome
    inkscape
    kdePackages.isoimagewriter
    kdePackages.filelight
    kdePackages.kdenlive
    obs-studio

    qimgv
    vipsdisp
  ];

  # turns out nix really doesn't like this being called kdePackages
  # expected a set but found a list: [ <<thunk>> <<thunk>> ... ]
  kdeConfigPackages = with pkgs; [
    klassy
    unstable.plasma-panel-colorizer
  ];

  devPackages = with pkgs; [
    git-filter-repo
    sourcegit
    # unstable.zed-editor
  ];

  # less used, heavy
  devPlusPackages = with pkgs; [
    android-studio
    #ghidra
    #github-desktop
    imhex
    intellij-idea
    kdePackages.kompare
    kdePackages.kontrast
    #okteta
    typst
    # jdt-language-server # for zed
  ];

  gamePackages = with pkgs; [
    ckan
    moonlight-qt
    protontricks
    rpcs3 # uncached on hydra because unfree
    #unstable.eden
    #ryubing
  ];

  fontPackages = with pkgs; [
    iosevka-legible
    lexend

    nerd-fonts.im-writing
    nerd-fonts.symbols-only

    noto-fonts
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    noto-fonts-emoji-blob-bin
  ];

  minecraftPackages = with pkgs; [
    cubiomes-viewer
    mcaselector
    prismlauncher
  ];

  miscPackages = with pkgs; [
    libjxl # cjxl
    oxipng
    x265

    # unstable.ollama-rocm
  ];
in
{
  inherit
    desktopPackages
    kdeBaseDesktopPackages
    desktopPlusPackages
    kdeConfigPackages
    devPackages
    devPlusPackages
    gamePackages
    fontPackages
    minecraftPackages
    miscPackages
    ;
}
