{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    scons
    python3
    pkg-config
  ];

  shellHook = import ./hook.nix "godot_cpp";
}
