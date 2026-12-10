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

  unityhubPackage = pkgs.unityhub.override {
    extraLibs = _: [
      pkgs.ncurses
    ];
  };

  unityhub = pkgs.writeShellScriptBin "unityhub" ''
    export LD_LIBRARY_PATH="/usr/lib:/usr/lib64''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    exec ${unityhubPackage}/bin/unityhub "$@"
  '';
in
{

  imports = [
    ./modules/home/flake-update.nix
    ./modules/home/shell.nix
  ];

  home.username = "aki";
  home.homeDirectory = "/home/aki";
  programs.git = {
    enable = true;
    settings.user = {
      name = "Aki";
      email = "119925169+kei-oc66@users.noreply.github.com";
    };
    lfs.enable = true;
  };

  home.stateVersion = "26.05";

  home.packages = (import ./packages.nix { inherit pkgs inputs; }) ++ ueScripts;

  programs.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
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

  #services.ollama = {
  #  enable = true;
  #  acceleration = "cuda";
  #  environmentVariables = {
  #    OLLAMA_MODELS = "/mnt/usb2/ollama-models";
  #  };
  #};

}
