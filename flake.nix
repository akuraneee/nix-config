{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    horizon = {
      url = "github:Aalummi/Horizon-NixOS-Launcher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, helium, horizon, ... }@inputs:
    let
      mkHost = hostModule: nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/common.nix
          hostModule
          ({ config, pkgs, ... }: {
            environment.systemPackages = import ./packages.nix {
              inherit pkgs inputs;
              inherit (config.networking) hostName;
            };
          })
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.akurane = import ./home.nix;
          }
        ];
      };
    in
    {
      nixosConfigurations = {
        nixos = mkHost ./hosts/pc/configuration.nix;
        laptop = mkHost ./hosts/laptop/configuration.nix;
      };
    };
}
