{lib, config, pkgs, ...}:

{
  options.aki.cli.enable = lib.mkEnableOption "cli setup";

  config = lib.mkIf config.aki.cli.enable {

    programs.fzf.enable = true;
    programs.zoxide.enable = true;
    programs.bat.enable = true;

    home.packages = with pkgs;
    [
      wget
      tree
      ripgrep
      btop
      tmux
      p7zip
      fetch
      dix
      rom
    ];
  };
}
