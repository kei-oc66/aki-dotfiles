{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/system/boot.nix
    ./modules/system/networking.nix
    ./modules/system/desktop.nix
    ./modules/system/graphics.nix
    ./modules/system/hardware.nix
    ./modules/system/users.nix
    ./modules/system/services.nix
    ./modules/system/nix.nix
  ];

  system.stateVersion = "26.05";

}
