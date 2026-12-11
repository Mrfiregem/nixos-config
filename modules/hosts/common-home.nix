{
  flake.modules.homeManager.commonHome = { lib, pkgs, ... }: {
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
    home.packages = [
      pkgs.ffmpeg # A video editing CLI utility.
      (pkgs.discord.override {
        withEquicord = true;
      })
    ]
    ++ lib.lists.optional pkgs.stdenv.hostPlatform.isLinux pkgs.wl-clipboard;
  };
}
