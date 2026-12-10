{ ... }:

{
  programs.git = {
    enable = true;

    settings.user = {
      name = "Aki";
      email = "119925169+kei-oc66@users.noreply.github.com";
    };

    lfs.enable = true;
  };
}
