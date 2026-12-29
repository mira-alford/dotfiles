{
  pkgs,
  ...
}:
{
  fonts.fontconfig.enable = true;

  programs = {
    zoxide.enableZshIntegration = true;
    fzf.enableZshIntegration = true;
    direnv.enableZshIntegration = true;
    carapace.enableZshIntegration = true;
    zsh = {
      enable = true;
      enableCompletion = true;
      oh-my-zsh = {
        enable = true;
      };
      plugins = [
        {
          name = "zsh-nix-shell";
          src = pkgs.zsh-nix-shell;
          file = "share/zsh-nix-shell/nix-shell.plugin.zsh";
        }
        {
          name = "zsh-auto-suggestions";
          src = pkgs.zsh-autosuggestions;
          file = "share/zsh-autosuggestions/zsh-autosuggestions.zsh";
        }
      ];
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      historySubstringSearch = {
        enable = true;
      };
    };
  };
}
