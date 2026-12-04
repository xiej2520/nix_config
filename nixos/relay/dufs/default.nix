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

  # keep the uid of the old container user so existing files stay owned by dufs
  users.users.dufs.uid = 990;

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

    extraConfig = ''
      client_max_body_size 20G;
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

  systemd.tmpfiles.rules = [
    "d /srv/dufs 2770 dufs dufs -"
  ];
}
