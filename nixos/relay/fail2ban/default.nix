{ ... }:
{
  # Define jails next to service e.g. ../dufs
  # The sshd jail is on by default, mostly cuts log noise.
  #   sudo fail2ban-client status [jail]
  #   sudo fail2ban-client set <jail> unbanip <ip>
  services.fail2ban = {
    enable = true;
    # Never ban tailscale devices.
    ignoreIP = [ "100.64.0.0/10" ];
    bantime = "1h";
    bantime-increment = {
      enable = true;
      maxtime = "168h";
    };
  };
}

