{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    clang
    lld
    cmake
    ninja
    python3
    git
    dotnet-sdk_8
    mono
  ];

  shellHook = ''
    export DEVSHELL_NAME="unreal-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
