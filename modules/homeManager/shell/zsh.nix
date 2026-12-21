{
  flake.modules.homeManager.zshConfig = { nixosConfig, ... }: {
    programs.zsh = {
      defaultKeymap = "emacs";

      # Save history to file shared between sessions.
      history = {
        size = 10000;
        save = 10000;
        append = true;
      };

      # Enable terminal integration.
      enableVteIntegration = true;

      # Configure Fish-like features.
      syntaxHighlighting.enable = true;
      autosuggestion.enable = true;

      shellAliases = {
        ls = "ls --color=auto";
        ll = "ls -lh";
        la = "ll -a";

        grep = "grep --color=auto";
      };

      siteFunctions = {
        mkcd = /* sh */ ''mkdir --parents "$1" && cd "$1"'';
        nix-switch =
          let
            host = nixosConfig.networking.hostName;
          in
          /* sh */ ''
            nixos-rebuild --sudo --flake "$HOME/nixos-config#${host}" "''${1:-switch}"
          '';
      };
    };
  };
}
