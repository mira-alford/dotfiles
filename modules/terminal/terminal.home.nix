{ self, ... }:
{
  imports = [
    "${self}/modules/terminal/packages.home.nix"
    "${self}/modules/terminal/starship.home.nix"
    "${self}/modules/terminal/zsh.home.nix"
    "${self}/modules/programs/helix.home.nix"
    "${self}/modules/programs/stylix.home.nix"
    "${self}/modules/services/direnv.home.nix"
  ];
}
