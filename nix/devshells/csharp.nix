{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    dotnet-sdk_10
    csharp-ls
    mono
  ];

  shellHook = import ./hook.nix "csharp";
}
