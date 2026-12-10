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
  boot.loader.systemd-boot.configurationLimit = 6;

  boot.blacklistedKernelModules = [ "mt7921e" ];
  boot.kernelModules = [
    "rtl8xxxu"
    "uintput"
  ];
  hardware.enableRedistributableFirmware = true;

  networking.hostName = "nixos-aki";
  networking.networkmanager.enable = true;

  systemd.services.battery-charge-limit = {
    description = "Set battery charging limit to 80%";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'echo 80 > /sys/class/power_supply/BAT1/charge_control_end_threshold'";
    };
  };

  time.timeZone = "Asia/Almaty";

  # i3
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
    videoDrivers = [
      "amdgpu"
      "nvidia"
    ];
  };

  # KDE Plasma
  services.desktopManager.plasma6.enable = true;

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
  ];

  services.journald.extraConfig = "Storage=persistent";
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.asusd.enable = true;
  #services.cloudflare-warp.enable = true;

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

  #fileSystems."/mnt/usb2" = {
  #  device = "/dev/disk/by-uuid/af906910-cccb-4420-bb30-8f206055e31a";
  #  fsType = "ext4";
  #  options = [ "nofail" ];
  #};

  #systemd.services.ollama.after = [ "mnt-usb2.mount" ];
  #systemd.services.ollama.wants = [ "mnt-usb2.mount" ];

  users.users.aki = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "input"
    ];
    shell = pkgs.bash;
  };

  programs.bash.enable = true;
  programs.i3lock.enable = true;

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

  hardware.opentabletdriver.enable = true;

  systemd.user.services.opentabletdriver = {
    unitConfig = {
      After = "graphical-session.target";
      ConditionEnvironment = [
        "|WAYLAND_DISPLAY"
        "|DISPLAY"
      ];
    };

    serviceConfig = {
      ExecStartPre = lib.mkForce (
        pkgs.writeShellScript "otd-wait-for-display" ''
          if [[ "$USER" = "gdm-greeter"* ||
                ( "$XDG_SESSION_TYPE" = "wayland" && -z "$WAYLAND_DISPLAY" ) ]]; then
            exit 1
          fi
        ''
      );

      RestartSec = "3s";
    };
  };

  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="input", MODE="0660"
  '';

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  systemd.targets.multi-user.wants = [ "warp-svc.service" ];

  services.xserver.xkb = {
    layout = "us,cn,ru";
    variant = ",ug,";
  };

  fonts.packages = with pkgs; [
    nerd-fonts.mononoki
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
