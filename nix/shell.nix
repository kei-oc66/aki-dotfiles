{
  pkgs ? import <nixpkgs> { },
  dotfilesDir,
}:
let
  unrealFHS = import ./devshells/unreal.nix { inherit pkgs dotfilesDir; };
  vulkanEnv = import ./devshells/vulkan.nix { inherit pkgs; };
  cLangEnv = import ./devshells/c.nix { inherit pkgs; };
  javaEnv = import ./devshells/java.nix { inherit pkgs; };
  unrealDev = import ./devshells/unreal-dev.nix { inherit pkgs; };
  zigEnv = import ./devshells/zig.nix { inherit pkgs; };
in
{
  inherit unrealFHS;

  devShells = {
    unreal = unrealFHS.env;
    vulkan = vulkanEnv;
    c = cLangEnv;
    java = javaEnv;
    unreal-dev = unrealDev;
    zig = zigEnv;
  };
}
