{ config, pkgs, ... }:

{
  home.username = "aki";
  home.homeDirectory = "/home/aki";
  programs.git = {
    enable = true;
    settings.user = {
      name = "Aki";
      email = "119925169+kei-oc66@users.noreply.github.com";
    };
  };
  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    sessionVariables = {
      OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };
    shellAliases = {
      e = "emacsclient -nw";
      rebuild = "sudo nixos-rebuild switch --flake ~/.aki-dotfiles/nix#nixos-aki";
      nvidia = "__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia __VK_LAYER_NV_optimus=NVIDIA_only";
      perfmode = "echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor";
      savemode = "echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor";
      checkmode = "cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor";
    };
    initExtra = builtins.readFile ../bash/extra.sh;
  };

  xdg.configFile."i3/config".source = ../i3/config;
  xdg.configFile."i3status/config".source = ../i3status/config;

  services.unclutter.enable = true;

  home.packages = with pkgs; [
    i3status
    ripgrep
    fzf
    btop
    alsa-utils
    fastfetch
    tmux
    feh
    telegram-desktop
    direnv
    clang-tools
    (writeShellScriptBin "nixfmt-wrapper" ''
      exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
    '')
  ];

  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal.family = "BigBlueTerm437 Nerd Font";
        size = 12;
      };
      colors = {
        primary = {
          background = "#000000";
          foreground = "#FFFFFF";
        };
      };
      window.opacity = 1.0;
    };
  };

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-nox;
    extraPackages =
      epkgs: with epkgs; [
        evil
        evil-collection
        which-key
        magit
        standard-themes
        base16-theme
        nerd-icons
        counsel
        ivy
        rainbow-delimiters
        nix-mode
        envrc
        eglot
        corfu
        corfu-terminal
      ];
  };

  services.emacs = {
    enable = true;
    client.enable = true;
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    font = "BigBlueTerm437 Nerd Font 11";
    theme = ../rofi/theme.rasi;
  };

  services.ollama = {
    enable = true;
    acceleration = "cuda";
    environmentVariables = {
      OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };
  };
}
