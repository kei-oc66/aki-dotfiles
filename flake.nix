{	
	description = "Workstation Nix";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-26.05";
		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, ... } : 
	let
		system = "x86_64-linux";
		pkgs = import nixpkgs { inherit system; };
	in {
		nixosConfigurations.nixos-aki = nixpkgs.lib.nixosSystem {
			inherit system;
			modules = [
				./configuration.nix
				home-manager.nixosModules.home-manager {
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.aki = import ./home.nix;
						backupFileExtension = "backup";
					};
				}
			];
		};

		# `nix develop .#unreal` from inside your UnrealEngine source checkout
		# gives Setup.sh / GenerateProjectFiles.sh / make a normal FHS layout
		# to run against, which NixOS doesn't provide by default.
		devShells.${system}.unreal = (pkgs.buildFHSEnv {
			name = "unreal-build-env";
			targetPkgs = p: with p; [
				bashInteractive
				dotnet-sdk_8
				mono
				clang
				lld
				cmake
				python3
				git
				unzip
				patchelf
				ncurses5
				glib
				nss
				nspr
				dbus
				at-spi2-atk
				at-spi2-core
				atk
				cups
				libdrm
				gtk3
				libxscrnsaver
				libxtst
				libxcomposite
				libxdamage
				libxfixes
				libxshmfence
				pango
				cairo
				gdk-pixbuf
				expat
				fontconfig
				freetype
				systemd
				libGL
				mesa
        libgbm
				vulkan-loader
				libxkbcommon
				alsa-lib
				pipewire
				libx11
				libxcursor
				libxi
				libxrandr
				libxinerama
				libxext
				libxrender
        libxcb
			];
			runScript = "bash";
		}).env;
	};
}
