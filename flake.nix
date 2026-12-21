{
  description = "A modular NixOS configuration.";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    stable.url = "github:NixOS/nixpkgs/nixos-25.11";

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      flake =
        let
          currentName = "emiya2467";
          currentSystem = "x86_64-linux";

          supportedSystems = [
            "x86_64-linux"
            "aarch64-linux"
          ];

          graphics = {
            x86_64-linux = {
              enable32Bit = true;
            };
            aarch64-linux = {
              enable32Bit = false;
            };
          };

          mkNixosConfig =
            system:
            inputs.nixpkgs.lib.nixosSystem {
              inherit system;

              modules = [
                ./nixos/automation/automation.nix
                ./nixos/desktop/desktop.nix
                ./nixos/personal/personal.nix

                ({ pkgs, ... }: {
                  nixpkgs.config.allowUnfree = true;
                  nixpkgs.hostPlatform = system;

                  hardware.graphics = graphics.${system} // {
                    enable32Bit = pkgs.lib.mkForce (graphics.${system}.enable32Bit or false);
                  };
                })
              ];

              specialArgs = {
                inherit inputs;
                user = {
                  name = currentName;
                  inherit system;
                };
                rustPkgs = inputs.fenix.packages.${system}.complete;
              };
            };
        in
        {
          nixosConfigurations =
            builtins.listToAttrs (
              map (system: {
                name = "nixos-${system}";
                value = mkNixosConfig system;
              }) supportedSystems
            )
            // {
              nixos = mkNixosConfig currentSystem;
            };
        };
    };
}
