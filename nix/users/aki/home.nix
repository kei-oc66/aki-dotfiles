{ pkgs, ... }:

{
  imports = [
    ../../modules/home/flake-update.nix
    ../../modules/home/shell.nix
    ../../modules/home/development.nix
    ../../modules/home/editors.nix
    ../../modules/home/terminal.nix
    ../../modules/home/git.nix
    ../../modules/home/gamedev.nix

  ];

  home.username = "aki";
  home.homeDirectory = "/home/aki";
  home.stateVersion = "26.05";

  aki.gamedev.enable = true;

  home.packages = import ../../packages.nix {
    inherit pkgs;
  };
}
