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
      cleartrash = "sudo nix-collect-garbage -d";
    };
    initExtra = builtins.readFile ../bash/extra.sh;
  };

  home.file.".config/bspwm/bspwmrc" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.aki-dotfiles/bspwm/bspwmrc";
    executable = true;
  };

  home.file.".config/sxhkd/sxhkdrc".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.aki-dotfiles/bspwm/sxhkdrc";
  home.file.".config/polybar/config.ini".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.aki-dotfiles/polybar/config.ini";

  home.packages = with pkgs; [
    ripgrep
    fzf
    btop
    alsa-utils
    fastfetch
    tmux
    telegram-desktop
    direnv
    feh
    rofi
    polybar
    clang-tools
    krita
    blender
    wiremix
    kitty
    fuzzel
    swaylock
    librewolf
    mpd-mpris
    (writeShellScriptBin "nixfmt-wrapper" ''
      exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
    '')
  ];

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-gtk;
    extraPackages =
      epkgs: with epkgs; [
        doom-themes
        doom-modeline
        evil
        evil-collection
        magit
        nerd-icons
        vertico
        rainbow-delimiters
        nix-mode
        envrc
        eglot
        corfu
        meson-mode
        persp-mode
        consult
        orderless
        marginalia
      ];
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  services.ollama = {
    enable = true;
    acceleration = "cuda";
    environmentVariables = {
      OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };
  };

  programs.kitty = {
    enable = true;
    settings = {
      hide_window_decorations = "yes";

      font_family = "ProFont IIx Nerd Font Mono";

      font_size = "16.0";
    };
  };
}
