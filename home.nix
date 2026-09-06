{ config, pkgs, ... } :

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
              local project="$1"
              setsid nix run "$HOME/.aki-dotfiles#unrealFHS" -- -c "cd \"$HOME/UnrealEngine\" && exec ./Engine/Binaries/Linux/UnrealEditor \"$project\"" > /tmp/unreal.log 2>&1 < /dev/null &
              disown 2>/dev/null || true
          }
      '';
  };

	home.packages = with pkgs; [
		rofi
		i3status
		ripgrep
		fzf
		btop
		alsa-utils
    fastfetch
    tmux
	];

	programs.alacritty = {
		enable = true;
		settings = {
			font = {
				normal.family = "JetBrainsMono Nerd Font";
				size = 11;
			};
			window.opacity = 1.0;
		};
	};

programs.emacs = {
    enable = true;
    package = pkgs.emacs-nox;
    extraPackages = epkgs: with epkgs; [
        evil
        evil-collection
        which-key
        magit
        doom-themes
        doom-modeline
        nerd-icons
        counsel
        ivy
        rainbow-delimiters
    ];
};

services.emacs = {
  enable = true;
  client.enable = true; 
  package = pkgs.emacs-nox;
};


}
