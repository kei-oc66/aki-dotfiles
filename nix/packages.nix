{ pkgs, inputs, ... }:

with pkgs;
[
  vim
  wget
  tree
  ripgrep
  gcc
  fzf
  kdePackages.okular
  btop
  tmux
  telegram-desktop
  direnv
  clang-tools
  krita
  blender
  wiremix
  haskell-language-server
  p7zip
  ormolu
  ghc
  vlc
  yt-dlp
  (writeShellScriptBin "nixfmt-wrapper" ''
    exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
  '')
  firefox
  qbittorrent
  zig
  zls
  aseprite
  steam
  prismlauncher
  flameshot
  obs-studio
  (
    (pkgs.unityhub.override {
      extraLibs = pkgs: [
        pkgs.ncurses
        pkgs.stdenv.cc.cc.lib
      ];
    }).overrideAttrs
    (old: {
      postFixup = (old.postFixup or "") + ''
        wrapProgram $out/opt/unityhub/unityhub \
          --prefix LD_LIBRARY_PATH : /usr/lib64
      '';
    })
  )
  csharp-ls
  dotnet-sdk_10
  appimage-run
  itch
  steam-run
  rofi
]
