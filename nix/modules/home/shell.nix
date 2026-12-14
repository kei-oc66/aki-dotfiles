{ dotfilesDir, ... }:

{
  programs.bash = {
    enable = true;

    initExtra = ''
      source "${dotfilesDir}/shells/bash/extra.sh"
      source "${dotfilesDir}/shells/bash/aliases.sh"
    '';
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = import ../../../shells/starship/starship-cfg.nix;
  };

}
