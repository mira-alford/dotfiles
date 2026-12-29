{
  config,
  lib,
  pkgs,
  self,
  ...
}:
{
  programs = {
    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    nushell = {
      enable = true;
      configFile.source = "${self}/assets/dotfiles/nu/config.nu";
      extraConfig = ''
        use ~/.cache/starship/init.nu
        # alias rn = ${pkgs.ranger}/bin/ranger
        cd $env.HOME
      '';
    };

    direnv.enableNushellIntegration = true;
  };
}
