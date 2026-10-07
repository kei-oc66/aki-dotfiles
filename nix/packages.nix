{ pkgs, inputs, ... }:

with pkgs;
[
  vim
  wget
  tree
  ripgrep
  fzf
  btop
  fastfetch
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
  inputs.spotatui.packages.${pkgs.stdenv.hostPlatform.system}.default
  (writeShellScriptBin "nixfmt-wrapper" ''
    exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
  '')
  nautilus
  globe-cli
  libreoffice
  firefox
  libresprite
  qbittorrent
  zig
  zls
]
