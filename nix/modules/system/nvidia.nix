{lib, config, pkgs, ...} :

{
  options.aki.nvidia.enable = lib.mkEnableOption "nvidia setup";

  config = lib.mkIf config.aki.nvidia.enable {

    services.xserver.videoDrivers = [
      "amdgpu"
      "nvidia"
    ];

    services.udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{device}=="0x25a2", TEST=="power/control", ATTR{power/control}="on"
    '';

   systemd.services.nvidia-rescan = {
     description = "Rescan PCI bus for missing NVIDIA dGPU";
     wantedBy = [ "multi-user.target" ];
     before = [ "display-manager.service" ];
     serviceConfig = {
       Type = "oneshot";
       RemainAfterExit = true;
     };
     script = ''
       for i in 1 2 3 4 5; do
         if [ -e /sys/bus/pci/devices/0000:01:00.0 ]; then
           break
         fi
         echo 1 > /sys/bus/pci/rescan
         sleep 2
       done
       ${pkgs.kmod}/bin/modprobe nvidia || true
       ${pkgs.kmod}/bin/modprobe nvidia_drm || true
       ${pkgs.kmod}/bin/modprobe nvidia_uvm || true
     '';
   };
   
     hardware.nvidia = {
       modesetting.enable = true;
       powerManagement.enable = true;
       powerManagement.finegrained = false;
       open = false;
       nvidiaSettings = true;
   
       package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
         version = "580.119.02";
         sha256_64bit = "sha256-gCD139PuiK7no4mQ0MPSr+VHUemhcLqerdfqZwE47Nc=";
         sha256_aarch64 = "";
         openSha256 = "";
         settingsSha256 = "sha256-sI/ly6gNaUw0QZFWWkMbrkSstzf0hvcdSaogTUoTecI=";
         persistencedSha256 = lib.fakeSha256;
       };
   
       prime = {
         offload = {
           enable = true;
           enableOffloadCmd = true;
         };
   
         amdgpuBusId = "PCI:5:0:0";
         nvidiaBusId = "PCI:1:0:0";
       };
     };
   };
}
