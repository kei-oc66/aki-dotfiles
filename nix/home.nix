{
  config,
  pkgs,
  inputs,
  ...
}:

let
  ueScript =
    name: ubtArgs:
    pkgs.writeShellScriptBin name ''
      set -euo pipefail
      proj=$(find "$PWD" -maxdepth 1 -name '*.uproject' | head -n1)
      [ -n "$proj" ] || { echo "No .uproject in $PWD" >&2; exit 1; }
      name=$(basename "$proj" .uproject)
      config=''${1:-Development}
      cmd=$(printf '%q ' \
        "$HOME/UnrealEngine/Engine/Build/BatchFiles/RunUBT.sh" \
        ${ubtArgs})
      exec nix run "$HOME/.aki-dotfiles/nix#unrealFHS" -- -c "$cmd"
    '';

  ueScripts = [
    (ueScript "uebuild" ''"''${name}Editor" Linux "$config" "-project=$proj" -NoHotReload -waitmutex'')
    (ueScript "ueclang" ''-mode=GenerateClangDatabase "-project=$proj" "''${name}Editor" Linux Development'')
  ];
in
{
  home.username = "aki";
  home.homeDirectory = "/home/aki";
  programs.git = {
    enable = true;
    settings.user = {
      name = "Aki";
      email = "119925169+kei-oc66@users.noreply.github.com";
    };
  };

  home.stateVersion = "26.05";

  programs.bash = {
    enable = true;
    sessionVariables = {
      OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };
    initExtra = builtins.readFile ../bash/extra.sh + "\n" + builtins.readFile ../bash/aliases.sh;
  };

  xsession.enable = true;

  xsession.windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
    config = ../xmonad/xmonad.hs;
  };

  home.packages = (import ./packages.nix { inherit pkgs inputs; }) ++ ueScripts;

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-gtk;
    extraPackages = import ../emacs/emacs-pkgs.nix;
  };

  services.emacs.startWithUserSession = "graphical";

  services.emacs = {
    enable = true;
    client.enable = true;
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  programs.kitty = {
    enable = true;
    settings = import ../kitty/kitty-cfg.nix;
    keybindings = import ../kitty/kitty-keybinds.nix;
  };

  services.ollama = {
    enable = true;
    acceleration = "cuda";
    environmentVariables = {
      OLLAMA_MODELS = "/mnt/usb2/ollama-models";
    };
  };

  services.picom = {
    enable = true;
    backend = "glx";
    vSync = true;
    settings = {
      corner-radius = 8;
      shadow = true;
      shadow-opacity = 0.5;
    };
  };

  xdg.configFile."yazi" = {
    source = ../yazi;
    recursive = true;
  };
}
