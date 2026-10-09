{
  description = "Workstation Nix";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spotatui = {
      url = "github:LargeModGames/spotatui";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-esp-dev.url = "github:mirrexagon/nixpkgs-esp-dev";

    nix-doom-emacs-unstraightened = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "";
    };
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
      shells = import ./shell.nix { inherit pkgs; };
    in
    {
      nixosConfigurations.nixos-aki = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              users.aki = import ./home.nix;
              backupFileExtension = "backup";

              sharedModules = [
                inputs.nix-doom-emacs-unstraightened.homeModule
              ];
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
