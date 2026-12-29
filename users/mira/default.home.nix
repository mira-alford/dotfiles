{
  pkgs,
  self,
  inputs,
  systemSettings,
  ...
}:
{
  imports = [
    "${self}/modules/programs/spotify.home.nix"
    "${self}/modules/programs/firefox.home.nix"
    "${self}/modules/programs/fastfetch.home.nix"
    "${self}/modules/programs/zathura.home.nix"
    "${self}/modules/programs/vencord.home.nix"
    "${self}/modules/programs/nixcord.home.nix"
    "${self}/modules/terminal/terminal.home.nix"
  ];

  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
    ];
  };

  home.packages = with pkgs; [
    devenv
    zed-editor

    ytmdesktop

    just
    make

    uv

    # Terminal
    btop-rocm

    zed-editor

    # Video/Audio
    feh # Image Viewer
    mpv # Media Player
    vlc # Media Player
    pavucontrol # Audio Control

    # Apps
    appimage-run

    # comma
    comma

    # git
    gh
    git-lfs

    zotero

    # image editors
    gimp
    krita

    # Bitwarden!
    bitwarden-desktop

    # Obsidian!
    obsidian

    slack
    zoom-us
    libreoffice

    anki-bin
    nautilus
    usbutils
    xorg.libXxf86vm
    polkit
    qsynth
    radeontop

    # Other random stuff that may or may not be used
    brightnessctl
    acpi
    playerctl

    rclone
  ];
}
