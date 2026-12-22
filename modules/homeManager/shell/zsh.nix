{
  flake.modules.homeManager.zshConfig =
    {
      lib,
      pkgs,
      nixosConfig,
      ...
    }:
    {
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

        initContent =
          let
            greeting = lib.mkAfter "${lib.getExe pkgs.fortune} -s";
            keyDefinitions = lib.mkOrder 550 /* sh */ ''
              typeset -g -A key
              key[Home]="''${terminfo[khome]}"
              key[End]="''${terminfo[kend]}"
              key[Delete]="''${terminfo[kdch1]}"
              key[Shift-Tab]="''${terminfo[kcbt]}"
              key[Control-Left]="''${terminfo[kLFT5]}"
              key[Control-Right]="''${terminfo[kRIT5]}"
            '';
            keybinds = /* sh */ ''
              # Configure extra keybinds to pair with Nix  defaults.
              bindkey -- "''${key[Home]}" beginning-of-line
              bindkey -- "''${key[End]}" end-of-line
              bindkey -- "''${key[Delete]}" delete-char
              bindkey -- "''${key[Shift-Tab]}" reverse-menu-complete
              bindkey -- "''${key[Control-Left]}"  backward-word
              bindkey -- "''${key[Control-Right]}" forward-word
            '';
          in
          lib.mkMerge [
            greeting
            keyDefinitions
            keybinds
          ];

        setOptions = [
          "AUTO_LIST"
          "AUTO_MENU"
          "COMPLETE_IN_WORD"
          "NO_MENU_COMPLETE"
        ];

        completionInit = /* sh */ ''
          # Initialize the completion system.
          zmodload zsh/complist
          autoload -Uz compinit && compinit

          # Arrow-key-driven menu.
          zstyle ':completion:*' menu select

          # Show descriptions and group completions.
          zstyle ':completion:*' verbose yes
          zstyle ':completion:*' group-name '''
          zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'
          zstyle ':completion:*:warnings' format '%F{red}no matches%f'

          # Colorize completions.
          zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"

          # Fish-like matching: smart case, then partial words, then substring
          zstyle ':completion:*' matcher-list \
            'm:{a-z}={A-Z}' \
            'm:{a-z}={A-Z} r:|[._-]=* r:|=*' \
            'm:{a-z}={A-Z} l:|=* r:|=*'

          # "/" searches within the open menu
          bindkey -M menuselect '/' history-incremental-search-forward
        '';
      };
    };
}
