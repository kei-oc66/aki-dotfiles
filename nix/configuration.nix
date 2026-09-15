{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.blacklistedKernelModules = [ "mt7921e" ];
  boot.kernelModules = [ "rtl8xxxu" ];
  hardware.enableRedistributableFirmware = true;

  networking.hostName = "nixos-aki";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Almaty";

  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
    videoDrivers = [
      "amdgpu"
      "nvidia"
    ];
  };

  services.journald.extraConfig = "Storage=persistent";

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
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

  hardware.bluetooth.enable = true;

  fileSystems."/mnt/usb2" = {
    device = "/dev/disk/by-uuid/af906910-cccb-4420-bb30-8f206055e31a";
    fsType = "ext4";
    options = [ "nofail" ];
  };

  systemd.services.ollama.after = [ "mnt-usb2.mount" ];
  systemd.services.ollama.wants = [ "mnt-usb2.mount" ];

  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.desktopManager.xterm.enable = false;
  services.displayManager.ly.enable = true;

  systemd.targets.sleep.enable = false;
  systemd.targets.suspend.enable = false;
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    IdleAction = "ignore";
  };

  users.users.aki = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.bash;
    packages = with pkgs; [
      tree
    ];
  };

  programs.bash.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    pciutils
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.profont
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";

}
