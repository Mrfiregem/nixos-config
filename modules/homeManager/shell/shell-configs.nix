{ self, ... }:

{
  flake.modules.homeManager.shellConfigs = {
    imports = with self.modules.homeManager; [
      # Shell configuration modules.
      fishConfig
      nushellConfig
      zshConfig

      # Auxiliary program configurations.
      starshipPrompt
    ];
  };
}
