{ config, pkgs, ... } :

{
	home.username = "aki";
	home.homeDirectory = "/home/aki";
	programs.git.enable = true;
	home.stateVersion = "26.05";
	programs.zsh = {
		enable = true;
		autosuggestion.enable = true;
		syntaxHighlight.enable = true;
	};

}
