{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    scons
    python3
    pkg-config
  ];

  shellHook = ''
    export DEVSHELL_NAME="godot_cpp-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
