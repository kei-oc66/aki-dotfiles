{lib, ...} :

{
  fileSystems."/boot".options = lib.mkForce [ "fmask=0077" "dmask=0077" ];
  
  networking.hostName = "aki-main";
  
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/desktop.nix
    ../../modules/system/nvidia.nix
    ../../modules/system/graphics.nix
    ../../modules/system/hardware.nix
    ../../modules/system/services.nix
    ../../modules/system/nix.nix
    ../../users/aki/default.nix
  ];

  aki.nvidia.enable = true;

  system.stateVersion = "26.05";
}
