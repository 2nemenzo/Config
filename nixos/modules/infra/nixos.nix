{
  lib,
  config,
  inputs,
  ...
}:

{
  options.configurations.nixos = lib.mkOption {
    type = lib.types.lazyAttrsOf (
      lib.types.submodule {
        options.module = lib.mkOption {
          type = lib.types.deferredModule;
        };
      }
    );

    default = { };
  };

  config.flake.nixosConfigurations = lib.mapAttrs (
    name:
    { module }:
    lib.nixosSystem {
      modules = [
        module
        inputs.home-manager.nixosModules.home-manager
        {
          nixpkgs = {
            config.allowUnfree = true;
            overlays = [
              inputs.antigravity-nix.overlays.default
              inputs.claude-code-nix.overlays.default
              inputs.codex-cli-nix.overlays.default
              inputs.mcp-nixos.overlays.default
            ];
          };
          home-manager.useGlobalPkgs = true;
        }
      ];
    }
  ) config.configurations.nixos;
}
