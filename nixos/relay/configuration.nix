{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

let
  hostname = "relay";
  username = "xiej";
  sshKeys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFhB/tgSMKMu1xaTPUr/RqhsQE81z3hJ7SOggatN259M jackyxie2520@gmail.com"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAtTUuPrFNCz0dGmhlsha1KVOJ54zcmDiCTaCEbd/HvJwhhw/VU0ITCOIPWjtldvnHHMw5eX4KAo6Jso9P2w/L/ktttUJrfu2U8DmQqzzinUt3zM+0w8CQY1X+rlVBt6a3EQ8lZJ8EgU6W5ORfcMN+/LFG2OBnsQjfxBJrSorIfGwtyjCbGOx9y0IGd6glqso2+lTbf62og5jvpgWQzItFJ9q4RvX4gJE1zPFUKPp9IDM5A3F8Qp2qzA2jJ72Ae4l9Qtf8NwTOnc8LSe+EfKYvj+X4Cx6RF5nGi9yc79f7qivsydCW+V08Tj+pUk1GOThalT+x64rYb/X7PXlYP4jSuEYMDaNZGVWS3wbqODX8htkHtsxWt1jGqrY3rpSAfeQbyldnb6gnf1RwG/PiOBIuQjm+mMVSCOIMI84ZrzMbukwU+jqNDnposzv0cHlebOHPCtYucAc/qw/Kv4b1Fc4ARxysq7nwwfxODHAvLls2U50NOu5zzkejL2d8h4Fwfo+6HKmmqA9OHCNwb80x62gPTt2xcWJtPn3806yJA+MGJ72EVS2MXB3xFLAUyHjI5HjxTZim5eU1sfZYMZGaS3DgtHcqupNj0z8CUWFI6ooEi1nGYeQbCtTPuxF3B5SzsVnIz0Adv63kqb4xYEkfhXi4Wd/IrikmiIR2uy34J2mB0rhvet4mmmwpVyy/MXJsO+gBtvM+472UfVxFP/j3erKRm6sASOCt9VvI2+2f5EXkSoQxGiXiT3v4o4U3Q3uRF8pz2aj/nuGe5DDWDzExrKlyjjuDfqNRXnbAeOBUVUeqgj+t5QC4tcC+sMMyZ7C9GtcalZIJNZZcLjWrI6LxfE1pWt5aejWrkULEhqAzr0IjJdPs1h2/yGH0MDBHci8/ug8U80C6ejKa6zXxhjtstn7adnMH2ukki6BECZTgDkn1lUmSGysgFQmy25WrKLcrNyqWq0hjuLqlCZd5NkjewBwlgd/fBJyihb9vvpvQX8Kag6dvWgzuklK4Uclri+2a4DqlaXmipl6RSZH2RgPxZ8DqagGzY2w+6tTbtqMGUGDHu9FFyg3TQHIq5+wd5An8Q2BxXUblqI6vipRwEdPC5o19c35xW9N7u8mcWcuk8/hHs24SCCsqrkA0e98ZUwRgD2AEi5p4yzdR/i9tKivH/eegz2i4O/bw1+/NGpfXZHDXzizstte9SQirWRSa8taxFf55Lsz2rkA08Lxcp4EVn4QIdxKXMecBo7Z3pNM/9aFUCEg2QSUx4vV4aCdDoQZToAGAkjiaGWfuxAJVkp5ZXL9HSIHH+3oslWzCbBu9JShUAjr/pSkQQm4nsUFZOG3wNk9hMRZwVkeiH2JnCqqpVjVTacSn4dc3OKR81NUA0qAUMFpHT7htt8YNJsLa7wjF69n0O0U3GCQv+rem4LIhFSA9Ju3XLKCdkZscy0Hjs8itha33Kv/H6xliHwY3ryybf1/2dszcEn2Ik7fr9dI/43CBIdE/25tipHYX6avCUkhUELd3GVMVT9BrtpQ26GlA6fgYPETeUXohHbXG7X0x9dt4I5mv4aFGVc0fTp3Px25h/qELgbFuZMv4zDPRJWMFSS1sk0qSlmSG0m1XlZ28Rg8ka+lf+PqbSdFgnW69g5CgN7ZT9+idrGArFxOAn5OcR7R8stMGu56Xv32hgFFlJnD/IWxoysog3/llg7G+LraORZeCxZYenW1/svL7k/W+kKmMzQv1ryGRbhk8mkevJ8TkDGrD3KjCwCPyZeOmaxgXYNmi1NG4gIqMsxs+Us0z9J2a xiej2520@WORKING-DESKTOP"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAkAJmaip669o7ts4dMXbSO/fYoR0RqAwFprUJlQN5ZPsUEw7b8dnwCbQoI48JstHd43uQCJPPbN8FYXNuXlH/YY6PQoCV4x20OReiWNjSTBx/SnrXcd3Dhp4ZqUaG6ABesc27YU7zcbximGyo9zW5/9+eMD/l1TCk9Gfcu5E9sw40LVLMaS4ZtEfJlGTKDvBWTBXsMPk2bEpHjFUuZnfWdmcRcFLhBhjQyHgRCs93HxHGraf96DCa+2iogfeo+zj2LYBSUFL9BIikfNGtXWZUNWjyYC8Jqmmp7af1xE1eCyJP3YeQlxRvzXIF5u3B4FPCmcD9PG5IrMhD1NJNJMKBpCzSSirGolZZgLULWkrMusj8TepZOeIimgaV7H605KC38x365k8OtdRUvnWR2zlC/vFrUsn2fTWjVaIxnRH63wheIx+RN8I9RZIm8R+/GliguXYDa3Jq787qT0Vnxg1LB//gu1Bz7acDiijWhnGE6ALZ4HkAwqXQ0O5P39PIWbB/2KoZ78v1iNolh118v4Z8TaaxHUDU76VR+msjPXynByTq6r2kxK9/AYxSDaA4n09MxvttQzwjMrB6HKFqEteelO18AsP1XO2X+ehuUCLcOSIQlWeHtsutqZZuIoGiVPajaNujeGIkLVi8AOfHIGBPjIxq80u/fRzgrrlnHMn7n11Wd3LAlrJlMa45u5a5Tz4CGQzUQLIyMKXz3yL6jSS/6CXsehgNrZjybMjCRZlBdYO6bV9u7rHxmEUifPqfCgl03/ZitIM6jetWaFAEHeePO+FaRwixR5+2RDvAp0zKI1WEYao3eRjfshBGXl/hd9V5E3LXC5H/+CWyR1kbgBeZhbRsbZnHVr9I9XaH4dTPfPUYBW4cvzvqWYcRzwHTdOvgJazGZy/LJAd52Gkc2ajnFIw4DbhA6WDXxaYkHRHVVK93ez1dBwQkHFkIY3b9Xe+GUiX6HvwPgNSdHR0kDRS+8J8qnpYi4ZnwnFtUUwx6kBj/yO3rf55IGIKY2qNmEoQHzvU/OF9pdZGsZ3xeqbFK061gL4umcAcqapxOO1x2G8ckn5GXrkmkHSRuEYVOgPYR9ZJSy3eTDzPwxOD9fFxRqq+hT4cZYP61TMgUETmQvExZA2yRUAKo+T+tuLhUJMxHEvF8bQgwOwGWa/MvzNEV6eIziFyt4aXQUsFC+RfsYWw01F48q2/6l6gspLStnjDSDT0pvVn6m4ijtpzm4RYxVO+WYaDTqEpJt48U2lDEDgP4Adv4wzrBHs1INMxyu5Mz+V7O3MG9wdKed8z+UZyzWHvjbXVIQbVWnPpRvMDBozB+aBAKGrtSuUYRABNUwmFnJJFFSPwz/VAiQTP5XxEn6TdeQbR+xFYT1clRF3XFVRihjM3xa7mlQyB4ObRb145lEKoq5+x2bU68Ej5/5BavVXVsY16pwp4EoGqkvBtmBefduzLcz9WexWvMRn1hfrQ5Sm210vO+5wdpUNsYZfzNg37kVzVRcxdOTzL6db78Gk0aTu9JXLrqroSph8oHw1V9CLtpQzXOPrDMIvRZFbHiIse24k+IZ1QYUey6AVEqSu/irZwboNdFJ7DaqMwDtwsr96nJbV2wFCf+RG77xVcLzYhk3fy+nAXlDCEgNVtWderOUwA+uJlXrMWwsrNHW2hndtI5XlIOTlfOVKUaqBExX9KlMLeamE1JVMhE8z8Wqrsg5Nckr4pWyzaIeSlyiuuVtXFQ8os6LjsJJoR4P1zeeHGnU2bEf8zoYnynA1lFpEdz72JPXSdZ43ZtmbMechma xiej2520@FW13PRO"
  ];
  locale = "en_US.UTF-8";
  timezone = "America/Chicago";

  domainName = "xiej.dev";
in
{
  imports = [
    ./hardware-configuration.nix
    ./disk-config.nix

    ./forgejo
    ./nginx
    ./memos
    ./dufs
    ./minecraft
    ./tailscale
    ./fail2ban
  ];

  _module.args = {
    inherit domainName;
  };

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 5;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  boot.zswap.enable = true;
  boot.kernel.sysctl = {
    "vm.swappiness" = 60; # default 60, 0–200: higher swaps program memory sooner instead of dropping file cache
  };
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      flake-registry = "";
    };
    channel.enable = false;
  };

  environment.systemPackages = with pkgs; [
    bat
    bottom
    curl
    eza
    fd
    git
    jdk25_headless # minecraft server
    jujutsu
    nh
    ripgrep
    systemctl-tui
    vim # not vim-full
    wget
    zellij
  ];

  programs.fish.enable = true;
  # https://wiki.nixos.org/wiki/Fish#Setting_fish_as_the_login_shell
  programs.bash = {
    interactiveShellInit = ''
      # "check if parent process is not fish" && "make nested shells work properly" && "no `bash -c`
      if grep -qv fish /proc/$PPID/comm && [[ $SHLVL == [12] ]] && [[ -z ''${BASH_EXECUTION_STRING} ]]; then
          # set $SHELL for better integration with programs like nix shell, tmux, etc.
          SHELL=${pkgs.fish}/bin/fish exec fish
      fi
    '';
  };

  networking.hostName = hostname;
  networking.networkmanager.enable = true;

  time.timeZone = timezone;
  i18n.defaultLocale = locale;

  systemd.targets.multi-user.enable = true;
  # Enable passwordless sudo.
  security.sudo = {
    wheelNeedsPassword = false;
    execWheelOnly = true;
  };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    authorizedKeysInHomedir = false;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # Disable autologin.
  services.getty.autologinUser = null;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [
    22
    80
    443
    25565 # minecraft server
  ];
  # networking.firewall.allowedUDPPorts = [ ... ];

  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  users = {
    mutableUsers = false;
    users.${username} = {
      isNormalUser = true;
      linger = true;
      extraGroups = [
        "dufs"
        "minecraft"
        "networkmanager"
        "wheel"
      ];
      openssh.authorizedKeys.keys = sshKeys;
    };
  };

  # Disable documentation for minimal install.
  documentation.enable = false;

  # https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion
  # https://nixos.org/manual/nixos/stable/release-notes
  system.stateVersion = "26.11"; # Did you read the comment?
}
