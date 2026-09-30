# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable"; # Add this line
    minegrub-theme.url = "github:Lxtharia/minegrub-theme";
    scroll-flake.url = "github:AsahiRocks/scroll-flake"; # Pulls scroll + nix module
  
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # 1. Add the ElyPrismLauncher input here
    ely-prism = {
      url = "github:ElyPrismLauncher/Launcher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, minegrub-theme, home-manager, scroll-flake, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      
      # 2. Add specialArgs to pass all inputs down to your configuration.nix
      specialArgs = { inherit inputs; };

      modules = [
        ./configuration.nix
        minegrub-theme.nixosModules.default
        scroll-flake.nixosModules.default # Imports the scroll module
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
        }
      ];
    };
  };
}

