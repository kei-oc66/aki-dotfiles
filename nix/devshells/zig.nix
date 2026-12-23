{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    zig
    zls
  ];

  shellHook = import ./hook.nix "zig";
}
