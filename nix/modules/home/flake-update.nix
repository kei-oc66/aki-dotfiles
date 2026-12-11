{ pkgs, dotfilesDir, ... }:

let
  updateFlake = pkgs.writeShellScript "update-flake" ''
    set -euo pipefail

    # Only run on Sunday (7 = Sunday).
    if [ "$(${pkgs.coreutils}/bin/date +%u)" != "7" ]; then
      exit 0
    fi

    state_dir="$HOME/.local/state/flake-update"
    week="$(${pkgs.coreutils}/bin/date +%G-W%V)"
    marker="$state_dir/$week"

    mkdir -p "$state_dir"

    # Don't update twice in the same week.
    if [ -e "$marker" ]; then
      exit 0
    fi

    echo "Updating Nix flake inputs..."

    ${pkgs.nix}/bin/nix \
      --extra-experimental-features "nix-command flakes" \
      flake update "${dotfilesDir}/nix"

    # Record only successful updates.
    touch "$marker"

    echo "Flake update completed!"
  '';
in
{
  systemd.user.services.flake-update = {
    Unit = {
      Description = "Update Nix flake inputs on first Sunday login";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      Type = "oneshot";
      ExecStart = "${updateFlake}";
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
