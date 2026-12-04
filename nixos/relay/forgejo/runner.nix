# Forgejo Actions runner, running jobs in rootful podman containers.
#
# Setup:
#  1. Forgejo: Site Administration > Actions > Runners > Create new runner.
#  2. Replace server.connections.default.uuid (not a secret), set enable = true.
#  3. Install token file (secret):
#       sudo install -Dm600 /dev/stdin /var/lib/secrets/forgejo-runner-token
#     then paste the token and press Ctrl-D.
{ config, lib, ... }:
let
  instance = config.services.forgejo-runner.instances.default;
in
{
  services.forgejo-runner.instances.default = {
    enable = false;
    settings = {
      runner = {
        capacity = 1;
        labels = [
          # GitHub names for existing workflows
          "ubuntu-latest:docker://node:24-bookworm"
          "debian-latest:docker://node:24-bookworm"
        ];
      };
      # Bypass nginx's JS cookie blocker
      server.connections.default = {
        url = "http://127.0.0.1:${toString config.services.forgejo.settings.server.HTTP_PORT}";
        uuid = "f6fcf628-89bf-4148-a993-28c7ab34b1e0";
      };
      # Don't mount (root) podman socket into job containers ("-" is already default)
      container.docker_host = "-";
    };
    secrets.server.connections.default.token_url = "/var/lib/secrets/forgejo-runner-token";
  };

  # root podman socket for runner
  systemd.services.forgejo-runner-default.environment = lib.mkIf instance.enable {
    DOCKER_HOST = "unix:///run/podman/podman.sock";
  };
}
