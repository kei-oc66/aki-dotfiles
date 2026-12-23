{
  networking.hostName = "aki-work";

  imports = [
    # ./hardware-configuration.nix

    # Shared system modules
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/nix.nix

    # Shared user configuration
    ../../users/aki/default.nix
  ];

  system.stateVersion = "26.05";
}
