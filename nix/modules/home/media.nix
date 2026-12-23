{lib, config, pkgs, ...}:

{
  options.aki.media.enable = lib.mkEnableOption "media setup";

  config = lib.mkIf config.aki.media.enable {

    home.packages = with pkgs;
    [
      wiremix
      yt-dlp
      ani-cli
      mpv
      vlc
      obs-studio
    ];
  };
}
