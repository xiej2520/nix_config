{ lib, domainName, ... }:
{
  # See setup steps in ./dufs.env.example to set up credentials
  services.dufs = {
    enable = true;
    servePath = "/srv/dufs";
    environmentFile = "/etc/dufs/dufs.env";
    settings = {
      assets = "${./assets}";

      allow-all = false;
      allow-upload = true;
      allow-delete = true;
      allow-search = true;
      allow-symlink = false;
      allow-archive = true;
      allow-hash = true;

      enable-cors = false;
      render-index = false;
    };
  };

  systemd.services.dufs.serviceConfig = {
    # Allow dufs group (xiej user) to read dufs /src/dufs
    UMask = lib.mkForce "0007";
    # extra hardening on top of the module's
    ProtectHome = true;
    ProtectProc = "invisible";
    ProcSubset = "pid";
    PrivateUsers = true;
    SystemCallFilter = [
      "@system-service"
      "~@privileged"
      "~@resources"
    ];
    SystemCallArchitectures = "native";
  };

  services.nginx.virtualHosts."files.${domainName}" = {
    forceSSL = true;
    enableACME = true;

    # separate log for fail2ban, allow 401s on other vhosts (Forgejo git over HTTPS)
    extraConfig = ''
      client_max_body_size 20G;

      access_log /var/log/nginx/access.log; # keep default access.log
      access_log /var/log/nginx/files.access.log;
    '';

    locations."/" = {
      proxyPass = "http://127.0.0.1:5000";

      extraConfig = ''
        proxy_request_buffering off;

        proxy_read_timeout 3600s;
        proxy_send_timeout 3600s;
        send_timeout 3600s;
      '';
    };
  };

  # Ban IPs for repeated wrong logins, only count 401s with a username.
  # Browsers get 401 without a username before the login prompt, don't count those.
  services.fail2ban.jails.dufs.settings = {
    filter = "dufs-auth";
    backend = "auto";
    logpath = "/var/log/nginx/files.access.log";
    port = "http,https";
    maxretry = 5;
    findtime = "10m";
  };
  environment.etc."fail2ban/filter.d/dufs-auth.conf".text = ''
    [Definition]
    failregex = ^<HOST> - (?!-\s)\S+ \[\] "[^"]*" 401\s
  '';

  systemd.tmpfiles.rules = [
    "d /srv/dufs 2770 dufs dufs -"
  ];
}

