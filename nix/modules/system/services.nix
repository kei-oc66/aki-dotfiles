{ pkgs, ... }:

{
  services.journald.settings.Journal = {
    Storage = "persistent";
  };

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
