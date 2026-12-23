{ pkgs, lib, dotfilesDir, ... }:

let
  updateFlake = pkgs.writeShellApplication {
    name = "update-flake";
    runtimeInputs = [ pkgs.nix pkgs.git ];
    text = ''
      nix --extra-experimental-features "nix-command flakes" \
        flake update --flake "${dotfilesDir}/nix"
    '';
  };
in
{
  systemd.user.services.flake-update = {
    Unit = {
      Description = "Update Nix flake inputs";
      StartLimitIntervalSec = "1h";
      StartLimitBurst = 5;
    };

    Service = {
      Type = "oneshot";
      ExecStart = lib.getExe updateFlake;
      Restart = "on-failure";
      RestartSec = "5min";
    };
  };

  systemd.user.timers.flake-update = {
    Unit.Description = "Update Nix flake inputs weekly";

    Timer = {
      OnCalendar = "Sun";
      Persistent = true;
    };

    Install.WantedBy = [ "timers.target" ];
  };
}
