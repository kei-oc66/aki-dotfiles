{ ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 6;
  };

  boot.loader.efi.canTouchEfiVariables = true;

  boot.blacklistedKernelModules = [
    "mt7921e"
  ];

  boot.kernelModules = [
    "rtl8xxxu"
    "uinput"
  ];
}
