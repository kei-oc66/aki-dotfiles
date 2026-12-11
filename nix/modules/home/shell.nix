{ ... }:

{
  programs.bash = {
    enable = true;

    sessionVariables = {
      # OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };

    initExtra = ''
      source "$HOME/.aki-dotfiles/bash/extra.sh"
      source "$HOME/.aki-dotfiles/bash/aliases.sh"
    '';
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = import ../../../starship/starship-cfg.nix;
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
