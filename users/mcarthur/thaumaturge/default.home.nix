{ pkgs, self, ... }:
{
  imports = [
    "${self}/modules/gaming/steam.home.nix"
    # "${self}/modules/gaming/games/vintage-story.home.nix"
  ];

  home.packages = with pkgs; [
    # Fan control stuff
    lm_sensors
    liquidctl

    ani-cli

    # Keyboard management for charybdis
    via
    vial
    # qmk
    # qmk_hid
    qmk-udev-rules

    # gaming stuff
    lutris
    protonup-ng
    heroic

    # minecraft
    prismlauncher

    osu-lazer-bin

    cameractrls-gtk4

    python314Packages.python-lsp-server
    python314Packages.ruff
    python314Packages.ty
    python314
  ];
}
