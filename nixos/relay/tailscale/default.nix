{ ... }:
{
  # Login once:
  #   sudo tailscale up
  services.tailscale = {
    enable = true;
    # UDP 41641 for direct connections instead of relays
    openFirewall = true;
  };
}

