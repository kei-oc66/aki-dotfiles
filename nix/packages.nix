{ pkgs, inputs, ... }:

with pkgs;
[
  vim
  wget
  autotiling
  tree
  ripgrep
  gcc
  fzf
  kdePackages.okular
  btop
  tmux
  telegram-desktop
  direnv
  feh
  rofi
  clang-tools
  krita
  blender
  wiremix
  librewolf
  haskell-language-server
  ormolu
  ghc
  sxiv
  yazi
  mupdf
  vlc
  betterlockscreen
  yt-dlp
  ani-cli
  mpv
  (writeShellScriptBin "nixfmt-wrapper" ''
    exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
  '')
  nautilus
  globe-cli
  libreoffice
  firefox
  qbittorrent
  zig
  zls
  aseprite
  cloudflare-warp
  steam
  prismlauncher
  xclip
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
  dotnet-sdk
  unclutter-xfixes
  xkb-switch
]
