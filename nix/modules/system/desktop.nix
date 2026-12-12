{ pkgs, ... }:

{
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;

    xkb = {
      layout = "us,cn,ru";
      variant = ",ug,";
    };
  };

services.xserver.excludePackages = with pkgs; [
  xterm
];

  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    konsole
    elisa
    kate
    khelpcenter
    okular
    ark
    spectacle
    plasma-browser-integration
    krdp
    kwalletmanager
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  fonts.packages = with pkgs; [
    nerd-fonts.mononoki
  ];
}
