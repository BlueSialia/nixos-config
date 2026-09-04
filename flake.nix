{
  description = "BlueSialia's NixOS workstation";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # Pinned to the last nixpkgs revision containing bitwarden-desktop 2025.12.1
    nixpkgs-bitwarden.url = "github:NixOS/nixpkgs/615fd647ecdbb02ddac68f08563771e3153002ad";

    # Track zed-editor from nixpkgs-unstable; nixos-26.05 lags far behind upstream.
    nixpkgs-zed.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-bitwarden,
      nixpkgs-zed,
      home-manager,
      plasma-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      # Standalone Home Manager pkgs: same nixpkgs config as the NixOS system,
      # plus overlays that pin/track specific packages (bitwarden, zed).
      homePkgs = import nixpkgs {
        inherit system;
        config = (import ./lib/nixpkgs-config.nix).nixpkgs.config;
        overlays = [
          (import ./lib/overlays/bitwarden.nix { inherit nixpkgs-bitwarden; })
          (import ./lib/overlays/zed.nix { inherit nixpkgs-zed; })
        ];
      };
    in
    {
      nixosConfigurations = {
        unblue-nixos = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/unblue-nixos/configuration.nix
          ];
        };
      };

      homeConfigurations = {
        bluesialia = home-manager.lib.homeManagerConfiguration {
          pkgs = homePkgs;
          modules = [
            plasma-manager.homeModules.plasma-manager
            ./home/bluesialia
          ];
        };
      };

      formatter.${system} = pkgs.nixfmt;

      checks.${system} = {
        nixosSystem = self.nixosConfigurations.unblue-nixos.config.system.build.toplevel;
        homeManager = self.homeConfigurations.bluesialia.activationPackage;
      };

      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          deadnix
          nil
          nixfmt
          statix
        ];
        shellHook = ''
          export PATH="$HOME/.local/share/mise/shims:$PATH"
        '';
      };
    };
}
