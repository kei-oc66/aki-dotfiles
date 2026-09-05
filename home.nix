{ config, pkgs, ... } :

{
	home.username = "aki";
	home.homeDirectory = "/home/aki";
	programs.git = {
		enable = true;
		userName = "Aki";
		userEmail = "119925169+kei-oc66@users.noreply.github.com";
	};
	home.stateVersion = "26.05";
	programs.bash = {
		enable = true;
	};

  programs.bash = {
    enable = true;
    initExtra = ''
        unreal() {
            local proj_arg=""
            if [ -n "$1" ]; then
                proj_arg="\"$1\""
            fi
            setsid nix develop "$HOME/.aki-dotfiles#unreal" --command bash -c "cd \"$HOME/UnrealEngine\" && ./Engine/Binaries/Linux/UnrealEditor $proj_arg" > /tmp/unreal.log 2>&1 < /dev/null &
            disown
        }
    '';
  };

	home.packages = with pkgs; [
		rofi
		i3status
		ripgrep
		fzf
		btop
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

	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;
		extraConfig = ''
			set number
			set relativenumber
			set mouse=a
			set expandtab
			set shiftwidth=2
			set tabstop=2
			set ignorecase
			set smartcase
			set clipboard=unnamedplus
		'';
	};

}
