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
    ../../modules/home/cli.nix
    ../../modules/home/media.nix
  ];

  home.username = "aki";
  home.homeDirectory = "/home/aki";
  home.stateVersion = "26.05";

  aki.gamedev.enable = true;
  aki.cli.enable = true;
  aki.media.enable = true;

  home.packages = import ../../packages.nix {
    inherit pkgs;
  };
}
