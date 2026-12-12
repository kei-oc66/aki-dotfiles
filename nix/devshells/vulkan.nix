{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    pkg-config
    gcc
    gdb
    clang-tools
    meson
    ninja
    glfw
    cglm
    shaderc
    vulkan-headers
    vulkan-loader
    vulkan-validation-layers
    imgui
    cmake
    glm
  ];

  shellHook = ''
    export VK_LAYER_PATH="${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d"
    export DEVSHELL_NAME="vulkan-dev"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
  '';
}
