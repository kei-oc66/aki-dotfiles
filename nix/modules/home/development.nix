{ pkgs, dotfilesDir, ... }:

{
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;

    config.warn_timeout = "5s";
  };

}
