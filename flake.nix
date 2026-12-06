{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    millennium.url = "github:SteamClientHomebrew/Millennium/next?dir=packages/nix";

    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
      # inputs.nixpkgs.follows = "nixpkgs"; # Omit this to get cachix working
    };
  };

  outputs = {
    nixpkgs,
    stylix,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    user = "samuel";
    hosts = [
      {
        hostname = "desktop";
        class = "desktop";
        stateVersion = "24.11";
        isMultiMonitor = true;
        xRes = "2560";
        yRes = "1440";
        leftmon = "PNP(AOC) Q27G4 1O0R3HA008126";
        middlemon = "PNP(AOC) Q27G4ZD RK2S3JA030933";
        rightmon = "PNP(AOC) Q27G4 1O0QAHA011808";
      }
      {
        hostname = "laptop";
        class = "desktop";
        stateVersion = "25.05";
        isMultiMonitor = false;
        xRes = "1920";
        yRes = "1080";
      }
      {
        hostname = "worktop";
        class = "desktop";
        stateVersion = "26.05";
        isMultiMonitor = false;
        xRes = "1920";
        yRes = "1080";
      }
      {
        # Server
        hostname = "void";
        class = "server";
        stateVersion = "26.05";
        isMultiMonitor = false;
        xRes = "2560";
        yRes = "1440";
      }
    ];
    stable-pkgs = import inputs.nixpkgs-stable {
      inherit system;
      config.allowUnfree = true;
    };

    makeSystem = host:
      nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs user stable-pkgs host;
          homeStateVersion = host.stateVersion;
        };
        modules = [
          {nixpkgs.overlays = [inputs.millennium.overlays.default];}
          ./hosts/${host.hostname}/configuration.nix
          stylix.nixosModules.stylix
        ];
      };
  in {
    nixosConfigurations = nixpkgs.lib.foldl' (configs: host:
      configs
      // {
        "${host.hostname}" = makeSystem host;
      }) {}
    hosts;
  };
}
