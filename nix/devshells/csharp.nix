{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    dotnet-sdk_10
    csharp-ls
    mono
  ];

  shellHook = ''
    export DEVSHELL_NAME="csharp-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
