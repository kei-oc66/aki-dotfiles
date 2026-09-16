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
    initExtra = builtins.readFile ../bash/extra.sh + "\n" + builtins.readFile ../bash/aliases.sh;
  };

  xsession.enable = true;

  xsession.windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
    config = ../xmonad/xmonad.hs;
  };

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
    clang-tools
    krita
    blender
    wiremix
    kitty
    librewolf
    haskell-language-server
    ormolu
    ghc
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
        haskell-mode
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
