{ ... }:

{
  boot.plymouth.enable = true;

  programs.aeroshell = {
    enable = true;

    fonts.segoe.enable = true;
    polkit.enable = true;

    aerothemeplasma = {
      enable = true;
      sddm.enable = true;
      plymouth.enable = true;
    };

  };
}
