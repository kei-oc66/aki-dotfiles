{ pkgs, dotfilesDir, ... }:

let
  ueScript =
    name: ubtArgs:
    pkgs.writeShellScriptBin name ''
      set -euo pipefail

      proj=$(find "$PWD" -maxdepth 1 -name '*.uproject' | head -n1)
      [ -n "$proj" ] || {
        echo "No .uproject in $PWD" >&2
        exit 1
      }

      name=$(basename "$proj" .uproject)
      config=''${1:-Development}

      cmd=$(printf '%q ' \
        "$HOME/UnrealEngine/Engine/Build/BatchFiles/RunUBT.sh" \
        ${ubtArgs})

      exec nix run "${dotfilesDir}/nix#unrealFHS" -- -c "$cmd"
    '';

  ueScripts = [
    (ueScript "uebuild" ''"''${name}Editor" Linux "$config" "-project=$proj" -NoHotReload -waitmutex'')
    (ueScript "ueclang" ''-mode=GenerateClangDatabase "-project=$proj" "''${name}Editor" Linux Development'')
  ];

in
{
  home.packages = ueScripts;

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;

    config.warn_timeout = "30s";
  };

}
