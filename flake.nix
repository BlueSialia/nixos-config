{
  description = "BlueSialia's NixOS workstation";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Pinned to the last nixpkgs revision containing bitwarden-desktop 2025.12.1
    nixpkgs-bitwarden.url = "github:NixOS/nixpkgs/615fd647ecdbb02ddac68f08563771e3153002ad";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-bitwarden, home-manager, ... }: {
    nixosConfigurations = {
      unblue-nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          ./hosts/unblue-nixos/configuration.nix

          home-manager.nixosModules.home-manager

          ({ ... }: {
            nixpkgs.overlays = [
              (import ./lib/overlays/bitwarden.nix { inherit nixpkgs-bitwarden; })
            ];
          })

          {
            home-manager.backupCommand = "mv -f \"$src\" \"$dst\"";
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.users.bluesialia = import ./home/bluesialia;
          }
        ];
      };
    };

    homeConfigurations = {
      bluesialia = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config = (import ./lib/nixpkgs-config.nix).nixpkgs.config;
          overlays = [
            (import ./lib/overlays/bitwarden.nix { inherit nixpkgs-bitwarden; })
          ];
        };
        modules = [ ./home/bluesialia ];
      };
    };
  };
}
