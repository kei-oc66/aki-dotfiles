{
  description = "Workstation Nix";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-rider.url = "github:NixOS/nixpkgs/c25784012c9982bca5b3e0de87e90bbdac8927d3";

    aerothemeplasma-nix = {
      url = "github:nyakase/aerothemeplasma-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      aerothemeplasma-nix,
      ...
    }:
    let
      system = "x86_64-linux";
      dotfilesDir = "$HOME/.aki-dotfiles";
      pkgs = import nixpkgs { inherit system; };
      riderPkgs = import inputs.nixpkgs-rider {
        inherit system;
        config.allowUnfree = true;
      };
      shells = import ./shell.nix { inherit pkgs dotfilesDir; };
    in
    {
      nixosConfigurations.nixos-aki = nixpkgs.lib.nixosSystem {
        inherit system;

        modules = [
          {
            nixpkgs.overlays = [
              (final: prev: {
                asusctl = inputs.nixpkgs-unstable.legacyPackages.${system}.asusctl;
                rom = inputs.nixpkgs-unstable.legacyPackages.${system}.rom;
              })
            ];
          }
          ./hosts/nixos-aki
          home-manager.nixosModules.home-manager
          aerothemeplasma-nix.nixosModules.aerothemeplasma-nix

          {
            home-manager = {
              extraSpecialArgs = {
                inherit dotfilesDir;
              };

              useGlobalPkgs = true;
              useUserPackages = true;

              users.aki = {
                imports = [ ./users/aki/home.nix ];

                home.packages = [
                  riderPkgs.jetbrains.rider
                ];
              };

              backupFileExtension = "backup";
            };
          }
        ];
      };

      devShells.${system} = shells.devShells;

      packages.${system}.unrealFHS = shells.unrealFHS;
    };
}
