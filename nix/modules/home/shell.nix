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

  programs.fastfetch = {
    enable = true;

    settings = {
      logo = {
        type = "small";
        source = "nixos";
        padding.right = 1;
      };

      display.separator = "  ";

      modules = [
        "title"
        "separator"
        "os"
        "kernel"
        "uptime"
        "shell"
        "terminal"
        "cpu"
        "memory"
      ];
    };
  };
}
