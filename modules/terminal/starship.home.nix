{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  programs = {

    bash = {
      enable = true;
      bashrcExtra = ''
        eval "\$(starship init bash)"
      '';
    };
    starship = {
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
          "$shell"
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

        shell = {
          format = "\\[[$indicator]($style)\\]";
          bash_indicator = "[BSH](fg:prev_bg bold bg:prev_fg)";
          nu_indicator = "[NSH](fg:prev_bg bold bg:prev_fg)";
          zsh_indicator = "[ZSH](fg:prev_bg bold bg:prev_fg)";
          disabled = false;
        };

        directory = {
          format = "\\[[$path]($style)\\]";
        };

        nix_shell = {
          disabled = false;
        };
      };
    };
  };
}
