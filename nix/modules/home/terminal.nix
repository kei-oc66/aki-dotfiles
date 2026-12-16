{ ... }:

{
  programs.kitty = {
    enable = true;
    settings = import ../../../terminals/kitty/kitty-cfg.nix;
    keybindings = import ../../../terminals/kitty/kitty-keybinds.nix;
    shellIntegration.mode = "no-cursor";
  };
}
