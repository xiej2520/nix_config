# PostgreSQL 17 -> 18 upgrade script, run `sudo upgrade-pg-cluster`
# Remove once the cluster is upgraded and stateVersion is bumped.
# https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading
{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    (
      let
        newPostgres = pkgs.postgresql_18;
        cfg = config.services.postgresql;
      in
      pkgs.writeScriptBin "upgrade-pg-cluster" ''
        set -eux
        systemctl stop forgejo postgresql

        export NEWDATA="/var/lib/postgresql/${newPostgres.psqlSchema}"
        export NEWBIN="${newPostgres}/bin"
        export OLDDATA="${cfg.dataDir}"
        export OLDBIN="${cfg.finalPackage}/bin"

        install -d -m 0700 -o postgres -g postgres "$NEWDATA"
        cd "$NEWDATA"
        # PostgreSQL 18 enables checksums by default, pg_upgrade needs them to match the old cluster
        sudo -u postgres "$NEWBIN/initdb" -D "$NEWDATA" --no-data-checksums ${lib.escapeShellArgs cfg.initdbArgs}

        sudo -u postgres "$NEWBIN/pg_upgrade" \
          --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
          --old-bindir "$OLDBIN" --new-bindir "$NEWBIN" \
          "$@"
      ''
    )
  ];
}
