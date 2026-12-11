{
  description = "A NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.6.0";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    home-manager,
    nixpkgs,
    ...
  }@inputs:

  let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      overlays = [ inputs.nix-vscode-extensions.overlays.default ];
    };
  in {
    nixosConfigurations = {
      aurum = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          inputs.nix-flatpak.nixosModules.nix-flatpak
          { nixpkgs.overlays = [ inputs.nix-vscode-extensions.overlays.default ]; }
          ./nixfiles/hosts/asus-laptop/configuration.nix
        ];
      };
    };

    homeConfigurations = {
      ashgoldofficial = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          ./nixfiles/home-manager/home.nix
        ];
      };
    };
  };
}
