# WSL

[NixOS-WSL](https://github.com/nix-community/NixOS-WSL?tab=readme-ov-file)

[Documentation](https://nix-community.github.io/NixOS-WSL/index.html)

1. Update WSL (or `wsl --install --no-distribution` if it isn't installed)

   ```Powershell
   wsl --update
   ```

2. Install from [`nixos.wsl`](https://github.com/nix-community/NixOS-WSL/releases/latest)

   ```Powershell
   wsl --install --from-file nixos.wsl
   ```

3. Build this config. Use `boot`, not `switch`: the default user changes from `nixos` to `xiej`.
   Use `path:` instead of git, which isn't installed yet.

   ```Powershell
   wsl -d NixOS --user root -- nixos-rebuild boot --flake path:/mnt/c/<path to nix_config>#WSL
   ```

4. Restart into the new user

   ```Powershell
   wsl -t NixOS
   wsl -d NixOS --user root exit
   wsl -t NixOS
   wsl -d NixOS
   ```

5. Inside NixOS, clone to `~/nix_config` (dotfile symlinks) and switch home-manager

   ```sh
   git clone https://github.com/xiej2520/nix_config.git ~/nix_config
   nix run github:nix-community/home-manager/release-26.11 -- switch --flake ~/nix_config#xiej@WSL
   ```
