{
  description = "Workstation Nix";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-rider.url = "github:NixOS/nixpkgs/c25784012c9982bca5b3e0de87e90bbdac8927d3";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spotatui = {
      url = "github:LargeModGames/spotatui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-esp-dev.url = "github:mirrexagon/nixpkgs-esp-dev";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      riderPkgs = import inputs.nixpkgs-rider {
        inherit system;
        config.allowUnfree = true;
      };
      shells = import ./shell.nix { inherit pkgs; };
    in
    {
      nixosConfigurations.nixos-aki = nixpkgs.lib.nixosSystem {
        inherit system;

        modules = [
          {
            nixpkgs.overlays = [
              (final: prev: {
                asusctl = inputs.nixpkgs-unstable.legacyPackages.${system}.asusctl;
              })
            ];
          }
          ./configuration.nix
          home-manager.nixosModules.home-manager

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;

              users.aki = {
                imports = [ ./home.nix ];

                home.packages = [
                  riderPkgs.jetbrains.rider
                ];
              };

              backupFileExtension = "backup";
            };
          }
        ];
      };

      devShells.${system} = shells.devShells // {
        esp32 = inputs.nixpkgs-esp-dev.devShells.${system}.esp32-idf;
      };

      packages.${system}.unrealFHS = shells.unrealFHS;
    };
}
