# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
pkgs: {
  # example = pkgs.callPackage ./example { };
  iosevka-legible = pkgs.callPackage ./iosevka-legible { };
  llama-cpp-custom = pkgs.callPackage ./llama-cpp-custom.nix {
    llama-cpp = (pkgs.unstable or pkgs).llama-cpp;
  };
}
