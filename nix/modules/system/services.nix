{ pkgs, ... }:

{
  services.journald.extraConfig = "Storage=persistent";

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

  systemd.targets.multi-user.wants = [
    "warp-svc.service"
  ];
}
