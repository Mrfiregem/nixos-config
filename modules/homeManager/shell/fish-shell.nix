{
  flake.modules.homeManager.fishConfig =
    {
      nixosConfig,
      pkgs,
      lib,
      ...
    }:
    {
      programs.fish = {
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

          words = {
            description = "Generate a list of random words.";
            body = /* fish */ ''
              argparse "n/count=" "l/length=" -- $argv
              or return

              set -l count 50; set -l length 5
              set -q _flag_count[1]; and set count $_flag_count[-1]
              set -q _flag_length[1]; and set length $_flag_length[-1]

              printf '--length: %d, --count: %d\n' $length $count

              curl --get \
                --data-urlencode "number=$count" \
                --data-urlencode "length=$length" \
                'https://random-word-api.herokuapp.com/word' 2>/dev/null |
                jq -r '.[]' |
                column
            '';
          };
        };
      };
    };
}
