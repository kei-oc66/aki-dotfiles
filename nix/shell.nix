{
  pkgs ? import <nixpkgs> { },
  dotfilesDir,
}:
let
  unrealFHS = import ./devshells/unreal_fhs.nix { inherit pkgs dotfilesDir; };
  vulkanEnv = import ./devshells/vulkan.nix { inherit pkgs; };
  cLangEnv  = import ./devshells/c_cpp.nix  { inherit pkgs; };
  javaEnv   = import ./devshells/java.nix   { inherit pkgs; };
  zigEnv    = import ./devshells/zig.nix    { inherit pkgs; };
  csEnv     = import ./devshells/csharp.nix { inherit pkgs; };
  simpleUeEnv     = import ./devshells/simple_unreal_shell.nix { inherit pkgs; };
  godotEnv     = import ./devshells/godot.nix { inherit pkgs; };
in
{
  inherit unrealFHS;

  devShells = {
    unreal_fhs = unrealFHS.env;
    vulkan = vulkanEnv;
    c_cpp      = cLangEnv;
    java   = javaEnv;
    zig    = zigEnv;
    csharp = csEnv;
    simple_unreal_shell = simpleUeEnv;
    godot_cpp = godotEnv;
  };
}
