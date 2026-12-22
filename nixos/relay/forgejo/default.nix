{ config, domainName, ... }:
let
  cfg = config.services.forgejo;
  srv = cfg.settings.server;
in
{
  imports = [
    ./runner.nix
  ];

  services.forgejo = {
    enable = true;
    database.type = "postgres";

    lfs.enable = true;

    settings = {
      server = {
        DOMAIN = "git.${domainName}";

        # You need to specify this to remove the port from URLs in the web UI.
        ROOT_URL = "https://${srv.DOMAIN}/";
        HTTP_ADDR = "127.0.0.1";
        HTTP_PORT = 3000;

        SSH_PORT = 22;
      };
      # You can temporarily allow registration to create an admin user.
      service.DISABLE_REGISTRATION = true;
      # Add support for actions, based on act: https://github.com/nektos/act
      actions = {
        ENABLED = true;
        DEFAULT_ACTIONS_URL = "github";
      };
      # Sending emails is completely optional
      # You can send a test email from the web UI at:
      # Profile Picture > Site Administration > Configuration >  Mailer Configuration
      mailer = {
        ENABLED = false;
        SMTP_ADDR = "mail.example.com";
        FROM = "noreply@${srv.DOMAIN}";
        USER = "noreply@${srv.DOMAIN}";
      };
      session.COOKIE_SECURE = true;

      #"cron.update_mirrors".SCHEDULE = "@every 8h";
      #mirror = {
      #  DEFAULT_INTERVAL = "8h";
      #  MIN_INTERVAL = "10m";
      #};

      ui = {
        DEFAULT_THEME = "custom";
        THEMES = "forgejo-auto,forgejo-light,forgejo-dark,custom";
      };
    };
  };

  # Forgejo uses its own git SSH keys in its home dir, need to make sshd read
  # them due to authorizedKeysInHomedir = false.
  services.openssh.extraConfig = ''
    Match User ${cfg.user}
      AuthorizedKeysFile %h/.ssh/authorized_keys
  '';

  systemd.tmpfiles.rules = [
    "d '${config.services.forgejo.customDir}/templates' 0750 forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public/assets/css' 0750 forgejo forgejo - -"

    "L+ '${config.services.forgejo.customDir}/templates/home.tmpl' - - - - ${./home.tmpl}"
    "L+ '${config.services.forgejo.customDir}/public/assets/css/theme-custom.css' - - - - ${./theme-custom.css}"
  ];
  # sudo systemd-tmpfiles --create
  # sudo systemctl restart forgejo

  # read -s -p "Forgejo password: " FORGEJO_PASSWORD
  # echo
  # sudo systemctl show forgejo -p ExecStart --value
  #sudo -u forgejo <forgejo path>
  #  --work-path /var/lib/forgejo \
  #  admin user create \
  #  --username <username> \
  #  --email <email> \
  #  --admin
  #  --password "$FORGEJO_PASSWORD"
  #


  # Forgejo
  services.nginx.virtualHosts."git.${domainName}" = {
    forceSSL = true;
    enableACME = true;

    extraConfig = ''
      client_max_body_size 512M;
    '';

    locations."/" = {
      proxyPass = "http://127.0.0.1:3000/";

      # stop scraping without JS
      extraConfig = ''
        if ($http_user_agent ~* "git/|git-lfs/") {
          set $bypass_cookie 1;
        }

        if ($cookie_free_cookies = "1") {
          set $bypass_cookie 1;
        }

        if ($bypass_cookie != 1) {
          add_header Content-Type text/html always;
          return 418 '<h1>this site requires javascript to prevent spam scraping</h1><script>document.cookie = "free_cookies=1; Path=/;"; window.location.reload();</script>';
        }
      '';
    };
  };
}
