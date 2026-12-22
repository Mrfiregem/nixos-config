{ self, ... }:

{
  flake.modules.homeManager.shellConfigs =
    { lib, config, ... }:
    let
      cfg = config.my.shellConfigs;
    in
    {
      imports = with self.modules.homeManager; [
        # Shell configuration modules.
        fishConfig
        nushellConfig
        zshConfig

        # Auxiliary program configurations.
        starshipPrompt
      ];

      options.my.shellConfigs = lib.mkOption {
        type = lib.types.submodule {
          options = {
            enabled = lib.mkOption {
              type = lib.types.listOf (
                lib.types.enum [
                  "fish"
                  "nushell"
                  "zsh"
                ]
              );
              default = [ ];
              description = "The shells you want to enable for your user.";
            };
            useStarship = lib.mkEnableOption "Enable starship integration for the shell(s).";
          };
        };
        default = { };
      };

      config = {
        programs = {
          fish.enable = builtins.elem "fish" cfg.enabled;
          nushell.enable = builtins.elem "nushell" cfg.enabled;
          zsh.enable = builtins.elem "zsh" cfg.enabled;
          starship.enable = cfg.useStarship;
        };
      };
    };
}
