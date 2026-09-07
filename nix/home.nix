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
    shellAliases = {
      e = "emacsclient -nw";
    };
    initExtra = ''
           unreal() {
          local project=""
          if [ -n "$1" ]; then
              project=$(realpath "$1" 2>/dev/null)
          fi
          setsid nix run "$HOME/.aki-dotfiles#unrealFHS" -- -c "cd \"$HOME/UnrealEngine\" && exec ./Engine/Binaries/Linux/UnrealEditor \"$project\"" > /tmp/unreal.log 2>&1 < /dev/null &
          disown 2>/dev/null || true
      }
      PS1='\[\e[38;2;57;255;20m\][\[\e[0m\]\u@\h:\w\[\e[38;2;57;255;20m\]]\[\e[0m\]\$ '
    '';
  };

  xdg.configFile."i3/config".source = ../i3/config;
  xdg.configFile."i3status/config".source = ../i3status/config;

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
      ];
  };

  services.emacs = {
    enable = true;
    client.enable = true;
  };

}
