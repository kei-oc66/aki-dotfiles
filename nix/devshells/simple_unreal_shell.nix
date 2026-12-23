{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    clang-tools
  ];

  shellHook = import ./hook.nix "unreal";
}
