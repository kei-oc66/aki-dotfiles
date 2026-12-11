{ pkgs, dotfilesDir, ... }:

{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
    extraPackages = import ../../../editors/emacs/emacs-pkgs.nix;
  };

  services.emacs = {
    enable = true;
    startWithUserSession = "graphical";
    client.enable = true;
  };

  programs.neovim = {
    enable = true;
    package = pkgs.neovim;
  };

  xdg.configFile."nvim".source = "${dotfilesDir}/editors/neovim";
}
