{
  description = "Ivan's NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, ... }: {
    darwinConfigurations."Ivans-MacBook-Air" = nix-darwin.lib.darwinSystem {
      modules = [ ./hosts/mac-air.nix ];
    };

    nixosConfigurations = {
      nixpc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./hosts/nixpc/configuration.nix ];
      };
    };
  };
}
