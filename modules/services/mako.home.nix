{ pkgs, ... }:
{
  home.packages = with pkgs; [
    libnotify
  ];

  services.mako = {
    enable = true;
    settings = {
      defaultTimeout = 3000;
    };
  };
}
