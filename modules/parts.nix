# Configure the top-level mkFlake for all other modules.
{ inputs, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.modules
    inputs.home-manager.flakeModules.home-manager

    inputs.treefmt-nix.flakeModule
  ];

  config = {
    systems = [
      "x86_64-linux"
      "aarch64-linux"
    ];

    perSystem = {
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          nixfmt.enable = true;
          rustfmt.enable = true;
          shfmt.enable = true;
        };
      };
    };
  };
}
