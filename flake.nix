{
  description = "MacBook Pro 2015 NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Pull in the community hardware overrides
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland.url = "github:hyprwm/Hyprland";
  };

  outputs = inputs@{
    self,
    nixpkgs,
    nixos-hardware, # Bind it here so you can access it below
    home-manager,
    hyprland,
    ...
  }:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.mbp2015 =
      nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs;
        };

        modules = [
          # --- Hardware Profiles ---
          # NOTE: If you have the 13-inch 2015 MBP, swap this line to:
          nixos-hardware.nixosModules.apple-macbook-pro-12-1
          # nixos-hardware.nixosModules.apple-macbook-pro-11-5

          ./hosts/mbp2015/configuration.nix

          home-manager.nixosModules.home-manager

          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.user = import ./home/home.nix;
          }
        ];
      };
  };
}
