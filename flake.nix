{
  description = "my nixos flake :3";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "github:FlameFlag/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  nixConfig = {
    extra-substituters = ["https://noctalia.cachix.org"];
    extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
  };

  outputs = inputs @ {
    nixpkgs,
    home-manager,
    ...
  }: let
    lib = nixpkgs.lib;

    use = names:
      map (name: let
        m = import ./modules/${name}.nix;
        unknown = lib.subtractLists ["nixos" "hm"] (lib.attrNames m);
      in
        assert lib.assertMsg (unknown == [])
        "modules/${name}.nix: unknown attribute(s) ${toString unknown}, expected only `nixos` and `hm`"; {
          key = "modules/${name}";
          imports = lib.optional (m ? nixos) m.nixos;
          home-manager.users.marci.imports = lib.optional (m ? hm) m.hm;
        })
      names;

    mkHost = name:
      lib.nixosSystem {
        specialArgs = {inherit inputs use;};
        modules = [home-manager.nixosModules.home-manager ./hosts/${name}/configuration.nix];
      };
  in {
    nixosConfigurations = {
      desktop = mkHost "desktop";
    };
  };
}
