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
        mkcd = ''mkdir --parents "$1" && cd "$1"'';
        nix-switch = /* sh */ ''
          nixos-rebuild --sudo \
            --flake "$HOME/nixos-config#${nixosConfig.networking.hostName}" \
            "''${1:-switch}"
        '';
      };

      initContent = /* sh */ ''
        # Configure extra keybinds to pair with Nix  defaults.
        typeset -g -A key
        key[Home]="''${terminfo[khome]}"
        key[End]="''${terminfo[kend]}"
        key[Delete]="''${terminfo[kdch1]}"
        key[Shift-Tab]="''${terminfo[kcbt]}"
        key[Control-Left]="''${terminfo[kLFT5]}"
        key[Control-Right]="''${terminfo[kRIT5]}"

        bindkey -- "''${key[Home]}" beginning-of-line
        bindkey -- "''${key[End]}" end-of-line
        bindkey -- "''${key[Delete]}" delete-char
        bindkey -- "''${key[Shift-Tab]}" reverse-menu-complete
        bindkey -- "''${key[Control-Left]}"  backward-word
        bindkey -- "''${key[Control-Right]}" forward-word
      '';
    };
  };
}
