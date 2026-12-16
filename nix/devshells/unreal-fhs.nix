{ pkgs, dotfilesDir, ... }:

pkgs.buildFHSEnv {
  name = "unreal-fhs";

  targetPkgs =
    p: with p; [
      bashInteractive
      starship
      alsa-lib
      dotnet-sdk_8
      mono
      clang
      clang-tools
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
      vulkan-loader
      icu
      openssl
      zlib
    ];

  runScript = ''
    bash --rcfile <(cat <<'EOF'
    source "${dotfilesDir}/shells/bash/extra.sh"
    export DEVSHELL_NAME="unreal shell"
    export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    eval "$(starship init bash)"
    source "${dotfilesDir}/shells/bash/auto-unreal.sh"
    EOF
    ) "$@"
  '';
}
