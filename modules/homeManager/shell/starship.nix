{
  flake.modules.homeManager.starshipPrompt = { pkgs, ... }: {
    programs.starship = {
      enable = true;
      settings = {
        command_timeout = 1500; # 1.5 seconds.
        vcs.order = [
          "jj"
          "git"
        ];
        nix_shell = {
          format = "via [$symbol( $name)]($style) ";
          symbol = "";
        };
        format = pkgs.lib.concatStrings [
          "$directory"
          "$vcs"
          "$package"
          "$crystal"
          "$gleam"
          "$golang"
          "$lua"
          "$nim"
          "$nodejs"
          "$python"
          "$rust"
          "$nix_shell"
          "$cmd_duration"
          "$line_break"
          "$character"
        ];
      };
    };
  };
}
