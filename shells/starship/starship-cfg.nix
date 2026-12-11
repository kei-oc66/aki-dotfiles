{
  format = ''
    $username$hostname''${env_var.DEVSHELL_NAME}$directory$rust$git_branch$golang$terraform$docker_context$python$nodejs$battery$cmd_duration$character
    [╰─λ: ](bold green)
  '';

  username = {
    style_user = "green bold";
    style_root = "red bold";
    format = "[$user]($style) ";
    show_always = true;
  };

  hostname = {
    ssh_only = false;
    format = "on [$hostname](bold yellow) ";
    trim_at = ".";
  };

  env_var.DEVSHELL_NAME = {
    variable = "DEVSHELL_NAME";
    format = "[$env_value](bold cyan) ";
  };

  character = {
    success_symbol = "[✔](bold green)";
    error_symbol = "[✗](bold red)";
  };

  git_branch = {
    format = "\\[[$symbol$branch]($style)\\]";
    symbol = " ";
    style = "bold green";
  };

  battery = {
    full_symbol = "󰁹";
    charging_symbol = "󰂄";
    discharging_symbol = "󰂃";

    display = [
      {
        threshold = 30;
        style = "bold red";
      }
    ];
  };

  cmd_duration = {
    min_time = 10000;
    format = "\\[[󰔟 $duration]($style)\\]";
    style = "yellow";
  };
}
