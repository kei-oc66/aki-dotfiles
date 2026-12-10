{ ... }:

{
  programs.kitty = {
    enable = true;
    settings = import ../../../kitty/kitty-cfg.nix;
    keybindings = import ../../../kitty/kitty-keybinds.nix;
  };
}
