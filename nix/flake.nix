{
  description = "Workstation Nix";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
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
              users.aki = import ./home.nix;
              backupFileExtension = "backup";
            };
          }
        ];
      };

      devShells.${system} = shells.devShells;
      packages.${system}.unrealFHS = shells.unrealFHS;
    };
}
