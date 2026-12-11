{
  lib,
  pkgs,
  ...
}:

{
  hardware.enableRedistributableFirmware = true;

  services.asusd.enable = true;

  # Battery charging limit
  systemd.services.battery-charge-limit = {
    description = "Set battery charging limit to 80%";
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo 80 > /sys/class/power_supply/BAT1/charge_control_end_threshold'";
    };
  };

  # OpenTabletDriver
  hardware.opentabletdriver.enable = true;

  systemd.user.services.opentabletdriver = {
    unitConfig = {
      After = "graphical-session.target";
      ConditionEnvironment = [
        "|WAYLAND_DISPLAY"
        "|DISPLAY"
      ];
    };

    serviceConfig = {
      ExecStartPre = lib.mkForce (
        pkgs.writeShellScript "otd-wait-for-display" ''
          if [[ "$USER" = "gdm-greeter"* ||
                ( "$XDG_SESSION_TYPE" = "wayland" && -z "$WAYLAND_DISPLAY" ) ]]; then
            exit 1
          fi
        ''
      );

      RestartSec = "3s";
    };
  };

  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="input", MODE="0660"
  '';
}
