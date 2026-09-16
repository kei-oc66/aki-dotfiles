{ pkgs, ... }:

with pkgs;
[
  vim
  wget
  tree
  ripgrep
  fzf
  btop
  alsa-utils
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
  (writeShellScriptBin "nixfmt-wrapper" ''
    exec ${nixfmt-rfc-style}/bin/nixfmt - "$@"
  '')
]
