{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    jdk21
    maven
    gradle
    jdt-language-server
  ];

  shellHook = ''
    export DEVSHELL_NAME="javaXDDDDDDDDD-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
