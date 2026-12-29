{
  config,
  lib,
  pkgs,
  self,
  ...
}:
let
  fade =
    {
      fromColor ? "prev_fg",
      toColor ? "prev_bg",
      fadeType ? "between",
      style ? "empty",
    }:
    let
      symbols = {
        dot = "•";

        lgt_shd = "░";
        med_shd = "▒";
        hvy_shd = "▓";
        ful_shd = "█";

        lgt_dia = "╱";
        med_dia = "🮨";
        hvy_dia = "🮙";

        btm_rgt_tri = "◢";
        top_lft_tri = "◤";
        out_stripe = "◤◢";
        in_stripe = "◢◤";
      };

      formatStep =
        {
          symbol,
          fgColor,
          bgColor,
        }:
        "[${symbol}](fg:${fgColor} bold bg:${bgColor})";

      # A seperator
      seperator = {
        empty = [ ];
        slash = [
          (formatStep {
            symbol = symbols.top_lft_tri;
            fgColor = fromColor;
            bgColor = "none";
          })
          (formatStep {
            symbol = symbols.in_stripe;
            fgColor = "prev_fg";
            bgColor = "none";
          })
          # (formatStep {
          #   symbol = symbols.lgt_dia;
          #   fgColor = "prev_fg";
          #   bgColor = "none";
          # })
          # (formatStep {
          #   symbol = symbols.med_dia;
          #   fgColor = "prev_fg";
          #   bgColor = "none";
          # })
          (formatStep {
            symbol = symbols.btm_rgt_tri;
            fgColor = toColor;
            bgColor = "none";
          })
          (formatStep {
            symbol = symbols.ful_shd;
            fgColor = toColor;
            bgColor = "prev_fg";
          })
        ];
        thin_slash = [
          (formatStep {
            symbol = symbols.med_dia;
            fgColor = toColor;
            bgColor = fromColor;
          })
          (formatStep {
            symbol = symbols.hvy_dia;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
          (formatStep {
            symbol = symbols.hvy_dia;
            fgColor = "prev_bg";
            bgColor = "prev_fg";
          })
          (formatStep {
            symbol = symbols.med_dia;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
          (formatStep {
            symbol = symbols.ful_shd;
            fgColor = toColor;
            bgColor = "prev_fg";
          })
        ];
        blur = [
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = toColor;
            bgColor = fromColor;
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_bg";
            bgColor = "prev_fg";
          })
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
          (formatStep {
            symbol = symbols.ful_shd;
            fgColor = toColor;
            bgColor = "prev_fg";
          })
        ];
      };

      # Fade from transparent to a color
      fadeIn = {
        empty = [ ];
        slash = [
          (formatStep {
            symbol = symbols.btm_rgt_tri;
            fgColor = toColor;
            bgColor = fromColor;
          })
        ];
        blur = [
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = toColor;
            bgColor = fromColor;
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_bg";
            bgColor = "prev_fg";
          })
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
        ];
      };

      # Fade from a color to transparent
      fadeOut = {
        empty = [ ];
        slash = [
          (formatStep {
            symbol = symbols.top_lft_tri;
            fgColor = fromColor;
            bgColor = toColor;
          })
        ];
        blur = [
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = toColor;
            bgColor = fromColor;
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_bg";
            bgColor = "prev_fg";
          })
          (formatStep {
            symbol = symbols.med_shd;
            fgColor = "prev_bg";
            bgColor = "prev_fg";
          })
          (formatStep {
            symbol = symbols.lgt_shd;
            fgColor = "prev_fg";
            bgColor = "prev_bg";
          })
        ];
      };

      fill = {
        empty = [ ];
        blur = [ symbols.dot ];
        slash = [
          symbols.in_stripe
        ];
      };

      selectedFade =
        if fadeType == "seperator" then
          seperator."${style}"
        else if fadeType == "fadeIn" then
          fadeIn."${style}"
        else if fadeType == "fadeOut" then
          fadeOut."${style}"
        else if fadeType == "fill" then
          fill."${style}"
        else
          throw "Invalid fade type: ${fadeType}.";
    in
    lib.concatStringsSep "" selectedFade;
in
{
  programs = {
    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    nushell = {
      enable = true;
      configFile.source = "${self}/assets/dotfiles/nu/config.nu";
      extraConfig = ''
        use ~/.cache/starship/init.nu
        alias rn = ${pkgs.ranger}/bin/ranger
        cd $env.HOME
      '';
    };

    direnv.enableNushellIntegration = true;

  };
}
