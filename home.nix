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
	programs.zsh = {
		enable = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;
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
