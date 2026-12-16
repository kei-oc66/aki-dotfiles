{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    pkg-config
    gcc
    gdb
    clang-tools
    meson
    cmakeMinimal
    ninja
    cjson
    SDL2
    sdl3
    raylib
    notcurses
    imgui
    raygui
    sfml
    glm
    cglm
  ];

  shellHook = ''
    export DEVSHELL_NAME="c/cpp-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
