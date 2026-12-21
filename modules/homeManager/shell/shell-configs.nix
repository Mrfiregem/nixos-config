{ self, ... }:

{
  flake.modules.homeManager.shellConfigs = {
    imports = with self.modules.homeManager; [
      fishConfig
      nushellConfig
      zshConfig
    ];
  };
}
