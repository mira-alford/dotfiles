{
  description = "Magical NixOS/Home-Manager Configuration";

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs?rev=58528b66f0a6d8776c77167abafbccd6d0fa147c"; # Nix Packages
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nix-formatter-pack.url = "github:Gerschtli/nix-formatter-pack";
    impermanence.url = "github:nix-community/impermanence";
    nix-index-database.url = "github:Mic92/nix-index-database";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland = {
      url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
    };
    anyrun = {
      url = "github:anyrun-org/anyrun";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    anyrun-nixos-options.url = "github:n3oney/anyrun-nixos-options";
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };
    Hyprspace = {
      url = "github:KZDKM/Hyprspace";
      inputs.hyprland.follows = "hyprland";
    };
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    helix.url = "github:helix-editor/helix/2cadec0";
    ags.url = "github:Aylur/ags";
    base16.url = "github:SenchoPens/base16.nix";
    stylix.url = "github:danth/stylix";
    sops-nix.url = "github:Mic92/sops-nix";
    peerix = {
      url = "github:cid-chan/peerix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lan-mouse.url = "github:feschber/lan-mouse";
    # niri.url = "github:sodiboo/niri-flake"; # Disabled until bugeats fix gets merge
    niri.url = "github:bugeats/niri-flake";
    commonix.url = "github:mcarthur-alford/commonix";
    nixcord.url = "github:kaylorben/nixcord";
    zen-browser.url = "github:MarceColl/zen-browser-flake";
    openconnect-sso = {
      url = "github:ThinkChaos/openconnect-sso/fix/nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    vintagestory-nix.url = "github:PierreBorine/vintagestory-nix";
    disko.url = "github:nix-community/disko/latest";
    disko.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, self, ... }@inputs:
    (inputs.commonix.generateOutputs { inherit self inputs; })
    // {
      # homeConfigurations = {
      #   "mcarthur@benefactor" = lib.mkHome {
      #     hostname = "benefactor";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     shell = "alucard";
      #   };
      #   "mcarthur@grimoire" = lib.mkHome {
      #     hostname = "grimoire";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard";
      #     shell = "alucard";
      #   };
      #   "mcarthur@mosaic" = lib.mkHome {
      #     hostname = "mosaic";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard-niri";
      #     shell = "alucard";
      #   };
      #   "mcarthur@thaumaturge" = lib.mkHome {
      #     hostname = "thaumaturge";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard-niri";
      #     shell = "alucard";
      #   };
      # };

      # nixosConfigurations = {
      #   benefactor = lib.mkHost {
      #     hostname = "benefactor";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #   };
      #   grimoire = lib.mkHost {
      #     hostname = "grimoire";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard";
      #   };
      #   mosaic = lib.mkHost {
      #     hostname = "mosaic";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard-niri";
      #   };
      #   thaumaturge = lib.mkHost {
      #     hostname = "thaumaturge";
      #     username = "mcarthur";
      #     system = "x86_64-linux";
      #     desktop = "alucard-niri";
      #   };
      # };
    };
}
