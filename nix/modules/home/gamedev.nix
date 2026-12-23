{lib, config, pkgs, ...}:

{
  options.aki.gamedev.enable = lib.mkEnableOption "gamedev setup";

  config = lib.mkIf config.aki.gamedev.enable {
    home.packages = with pkgs;
    [
      godot_4
      krita
      blender
      aseprite
    ];
  };
}
