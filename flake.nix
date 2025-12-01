{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    }

  };

  outputs = { self, nixpkgs, ... }@inputs: {
    let
      mkHost = {
        hostname,
        system,
        username
      } : nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
          inherit hostname;
          inherit system;
          inherit username;
        };
        modules = [
          ./hosts/${hostname}s
        ];
      };
    in {
      nixosConfigurations = {
        virtualnixos = mkHost {
          hostname = "virtualnixos";
          system = "aarch64-linux";
          username = "mak";
        };
      };
    }

  };
}
