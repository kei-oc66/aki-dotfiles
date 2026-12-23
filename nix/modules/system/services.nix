{ pkgs, ... }:

{
  services.journald.settings.Journal = {
    Storage = "persistent";
  };

  systemd.user.settings.Manager.DefaultTimeoutStopSec = "15s";

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  environment.systemPackages = with pkgs; [
    pciutils
    asusctl
    lm_sensors
    stress-ng
    brightnessctl
  ];

}
