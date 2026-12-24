{
  description = "My Nix Config";

  inputs = {
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cursor-clip.url = "github:Sirulex/cursor-clip";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      inherit (self) outputs;
      systems = [
        "aarch64-linux"
        "i686-linux"
        "x86_64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system: import ./pkgs nixpkgs.legacyPackages.${system});
      overlays = import ./overlays { inherit inputs; };
      nixosConfigurations = {
        rog-strix = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs outputs;
            username = "s1l3ntkl1ll3r";
            hostname = "rog-strix";
          };
          modules = [
            ./hosts/rog-strix
          ];
        };

        nixvm = nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs outputs;
            username = "joker";
            hostname = "nixvm";
          };
          modules = [
            {
              virtualisation.vmVariant = {
                virtualisation = {
                  memorySize = 8192;
                  cores = 4;
                  diskSize = 20480;
                  qemu.options = [
                    "-vga none"
                    "-device virtio-vga-gl"
                    "-display gtk,gl=on"
                  ];
                };
              };
            }
            ./hosts/nixvm
          ];
        };
      };
    };
}
