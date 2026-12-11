{ pkgs, config, ... }:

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

  home.packages = import ../../../editors/neovim/nvim-pkgs.nix {
    inherit pkgs;
  };
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.aki-dotfiles/editors/neovim";
}
