{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    clang-tools
  ];

  shellHook = ''
    export DEVSHELL_NAME="simple_unreal-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
