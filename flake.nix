{
  description = "NixOS flake for my laptop";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };
  };

  nixConfig = {
    extra-substituters = [
      "https://cache.lantian.pub/lantian"
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nix-cachyos-kernel,
      ...
    }@inputs:
    {
      nixosConfigurations = {
        antares = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
            inherit nix-cachyos-kernel;
          };
          modules = [
            ./hosts/antares/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;

              home-manager.users.vikas = import ./modules/home;
              home-manager.extraSpecialArgs = { inherit inputs; };
            }
          ];
        };

        #         antares = nixpkgs.lib.nixosSystem {
        #           specialArgs = {
        #             inherit inputs;
        #             inherit nix-cachyos-kernel;
        #           };
        #           modules = [
        #             ./nixos/configuration.nix
        #             home-manager.nixosModules.home-manager
        #             {
        #               home-manager.useGlobalPkgs = true;
        #               home-manager.useUserPackages = true;
        #
        #               home-manager.users.vikas = import ./home;
        #               home-manager.extraSpecialArgs = { inherit inputs; };
        #             }
        #           ];
        #         };
      };
    };
}
