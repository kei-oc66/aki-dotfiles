{ pkgs, config, inputs, ... }:

let
  emacsPackages = import ../../../editors/emacs/emacs-pkgs.nix;

  neomacs = inputs.neomacs.packages.${pkgs.stdenv.hostPlatform.system}.default;

  neomacsEpkgs = pkgs.emacsPackagesFor neomacs;

  neomacsWithPackages =
    neomacsEpkgs.emacsWithPackages emacsPackages;

  neomacsRenamed = pkgs.runCommand "neomacs-renamed" {} ''
    mkdir -p $out/bin

    ln -s ${neomacsWithPackages}/bin/neomacs $out/bin/neomacs
    ln -s ${neomacsWithPackages}/bin/neomacsclient $out/bin/neomacsclient
  '';
in
{
  systemd.user.services.neomacs = {
    Unit = {
      Description = "Neomacs daemon";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      Type = "forking";
      ExecStart = "${neomacsRenamed}/bin/neomacs --daemon=main";
      ExecStop = "${neomacsRenamed}/bin/neomacsclient -s main -e '(kill-emacs)'";
      Restart = "on-failure";
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

  home.packages =
    [ neomacsRenamed ]
    ++ import ../../../editors/neovim/nvim-pkgs.nix {
      inherit pkgs;
    };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.aki-dotfiles/editors/neovim";

  xdg.configFile."emacs/init.el".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.aki-dotfiles/editors/emacs/init.el";
}
