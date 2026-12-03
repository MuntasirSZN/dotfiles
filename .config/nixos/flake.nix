{
  description = "My flakes nixos setup";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    cachyos-settings = {
      url = "github:Daaboulex/cachyos-settings-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mybase_blocklist = {
      url = "https://download.dnscrypt.info/blacklists/domains/mybase.txt";
      flake = false;
    };
    # NOTE: If hyprland gets updated, update this rev.
    # temporary workaround until https://github.com/NixOS/nixpkgs/pull/581650 is merged.
    hypr-dynamic-cursors = {
      url = "github:VirtCode/hypr-dynamic-cursors?rev=2749c9d2c4377a3bb8d37bb3358c7f11fb77f2d2";
      flake = false;
    };
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # HACK: This is a temporary workaround until https://github.com/NixOS/nixpkgs/pull/594228 is merged.
    mynixosfork.url = "github:MuntasirSZN/nixpkgs/new-appmanager";
  };

  nixConfig = {
    extra-substituters = [
      "https://muntasirszn.cachix.org"
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "muntasirszn.cachix.org-1:GyaRcs9ZtBeMZxeVi5czi8EcNv7aWRBI6QdDIWhSKvA="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      lanzaboote,
      chaotic,
      disko,
      nur,
      hjem,
      mynixosfork,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      forkPkgs = import mynixosfork {
        localSystem = system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
          };
          modules = [
            {
              nixpkgs.hostPlatform = system;
            }
            nur.modules.nixos.default
            disko.nixosModules.disko
            hjem.nixosModules.default
            ./disks.nix
            ./hjem.nix
            ./hardware-configuration.nix
            ./configuration.nix
            chaotic.nixosModules.default
            lanzaboote.nixosModules.lanzaboote
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.muntasir = import ./home.nix;
                extraSpecialArgs = {
                  inherit inputs;
                  inherit forkPkgs;
                };
              };
            }
          ];
        };
      };
    };
}
