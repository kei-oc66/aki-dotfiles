{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    jdk21
    maven
    gradle
    jdt-language-server
  ];

  shellHook = import ./hook.nix "java_xdd";
}
