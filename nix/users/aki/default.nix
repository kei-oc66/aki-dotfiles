{ pkgs, ... }:

{
  users.users.aki = {
    isNormalUser = true;

    extraGroups = [
      "wheel"
      "networkmanager"
      "input"
    ];

    shell = pkgs.bash;
  };

  programs.bash.enable = true;
}
