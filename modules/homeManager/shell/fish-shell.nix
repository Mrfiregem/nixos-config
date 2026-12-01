{
  flake.modules.homeManager.fishShell =
    {
      nixosConfig,
      pkgs,
      lib,
      ...
    }:
    {
      programs.fish = {
        enable = true;

        functions = {
          nix-switch = {
            description = "Rebuild the NixOS configuration flake.";
            argumentNames = "action";
            body =
              let
                host = nixosConfig.networking.hostName;
              in
              /* fish */ ''
                set -q action[1]
                or set action 'switch'

                nixos-rebuild --sudo --flake "$HOME/nixos-config#${host}" $action
              '';
          };

          mkcd = {
            description = "Create and switch to a new directory.";
            argumentNames = "path";
            body = "mkdir -p $path; cd $path";
          };

          fish_greeting = {
            description = "Show a fortune when Fish is started.";
            body = "${lib.getExe pkgs.fortune} -s";
          };
        };
      };
    };
}
