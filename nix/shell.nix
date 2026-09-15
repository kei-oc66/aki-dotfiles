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
    runScript = "bash --rcfile <(echo 'PS1=\"(unreal-fhs) \\u@\\h:\\w\\$ \"')";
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
    ];
    shellHook = ''
      export VK_LAYER_PATH="${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d"
      export PS1="(vulkan-dev) \u@\h:\w\$ "
    '';
  };

  sdl2Env = pkgs.mkShell {
    packages = with pkgs; [
      pkg-config
      gcc
      gdb
      clang-tools
      meson
      ninja
      cjson
      SDL2
    ];
    runScript = "bash --rcfile <(echo 'PS1=\"(sdl2-dev) \\u@\\h:\\w\\$ \"')";
  };

  raylibEnv = pkgs.mkShell {
    packages = with pkgs; [
      raylib
      gcc
      gdb
      meson
      ninja
    ];
    runScript = "bash --rcfile <(echo 'PS1=\"(raylib-dev) \\u@\\h:\\w\\$ \"')";
  };
in
{
  inherit unrealFHS;

  devShells = {
    unreal = unrealFHS.env;
    vulkan = vulkanEnv;
    sdl2 = sdl2Env;
    raylib = raylibEnv;
  };
}
