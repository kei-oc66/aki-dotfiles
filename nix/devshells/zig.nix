{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    zig
    zls
  ];

  shellHook = ''
    export DEVSHELL_NAME="zig-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
