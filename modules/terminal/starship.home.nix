{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    enableTransience = true;
    presets = [ "bracketed-segments" ];

    settings = {
      add_newline = false;
      scan_timeout = 10;

      format = lib.concatStrings [
        # "$username"
        "$directory"
        "$git_branch"
        # "$git_metrics"
        "$git_status"
        # "$git_commit"
        "$nix_shell"
        # "$direnv"
        "$line_break"
        "$battery"
        "$character"
      ];

      directory = {
        format = "\\[[$path]($style)\\]";
      };

      nix_shell = {
        disabled = false;
      };
    };
  };
}
