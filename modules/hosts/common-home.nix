{ self, ... }:

{
  flake.modules.homeManager.commonHome = { lib, pkgs, ... }: {
    # Configure shells for when user enables them.
    imports = [ self.modules.homeManager.shellConfigs ];

    # Manage XDG base directories.
    xdg.enable = true;

    # Install a core set of programs.
    programs = {
      # CLI programs
      bat.enable = true; # Pager with syntax highlighting.
      btop.enable = true; # TUI Process monitor.
      fd.enable = true; # Ergonomic `find` replacement.
      fzf.enable = true; # Fuzzy finder.
      jq.enable = true; # JSON terminal processor.
      ripgrep.enable = true; # A `grep` replacement.
      tealdeer.enable = true; # Quick alternative to man pages.
      # A terminal file manager.
      yazi = {
        enable = true;
        keymap = {
          mgr.prepend_keymap = [
            {
              run = "open --hovered";
              on = [ "<C-o>" ];
            }
          ];
        };
      };
      zoxide.enable = true; # Quickly navigate common folders.

      # GUI apps
      firefox.enable = true; # A web browser.
      keepassxc.enable = true; # A password manager.
    };

    # Other programs that don't take configuration.
    home.packages =
      let
        inherit (pkgs.stdenv.hostPlatform) system isLinux;
      in
      [
        # A video editing CLI utility.
        pkgs.ffmpeg
        # Online chatting app.
        (pkgs.discord.override {
          withEquicord = true;
        })

        # Rename files in a directory to their hashes.
        self.packages.${system}.md5rename
      ]
      ++ lib.lists.optionals isLinux [ pkgs.wl-clipboard ];
  };
}
