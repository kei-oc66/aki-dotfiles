{
  pkgs ? import <nixpkgs> { },
}:
let
  unrealFHS = pkgs.buildFHSEnv {
    name = "unreal-build-env";
    targetPkgs =
      p: with p; [
        bashInteractive
        alsa-lib
        dotnet-sdk_8
        mono
        clang
        lld
        cmake
        python3
        git
        unzip
        patchelf
        ncurses5
        glib
        nss
        nspr
        dbus
        at-spi2-atk
        at-spi2-core
        atk
        cups
        libdrm
        gtk3
        libxscrnsaver
        libxtst
        libxcomposite
        libxkbcommon
        libxdamage
        libxfixes
        libxshmfence
        pango
        cairo
        gdk-pixbuf
        expat
        fontconfig
        freetype
        systemd
        libGL
        libgbm
        libxcb
        libx11
        libxcursor
        libxi
        libxrandr
        libxinerama
        libxext
        libxrender
      ];
    runScript = "bash --rcfile <(echo 'source ~/.aki-dotfiles/bash/extra.sh; PS1=\"(unreal-fhs) \\u@\\h:\\w\\$ \"')";
  };

  vulkanEnv = pkgs.mkShell {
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
    '';
  };

  cLangEnv = pkgs.mkShell {
    packages = with pkgs; [
      pkg-config
      gcc
      gdb
      clang-tools
      meson
      cmakeMinimal
      ninja
      cjson
      SDL2
      sdl3
      raylib
      notcurses
      imgui
      raygui
      sfml
      glm
    ];
    shellHook = ''
      export DEVSHELL_NAME="c-dev"
    '';
  };

  javaEnv = pkgs.mkShell {
    packages = with pkgs; [
      jdk21
      maven
      gradle
      jdt-language-server
    ];
    shellHook = ''
      export DEVSHELL_NAME="javaXDDDDDDDDD-dev"
    '';
  };
in
{
  inherit unrealFHS;

  devShells = {
    unreal = unrealFHS.env;
    vulkan = vulkanEnv;
    c = cLangEnv;
    java = javaEnv;
  };
}
