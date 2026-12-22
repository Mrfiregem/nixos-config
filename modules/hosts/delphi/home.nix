{ self, ... }:
{
  flake.modules.homeManager.delphiUser = { pkgs, ... }: {
    imports = with self.modules.homeManager; [
      commonHome
      gnomeModule
      flatpakModule
      plasmaCursorTheme

      artTools
      gaming
      ghostty
      git
      jujutsu
      mediaTools
      neovimEditor
      spicetify
      starshipPrompt
      vscodeEditor
      zedEditor
    ];

    # Home Manager boilerplate.
    home.username = "cheer";
    home.homeDirectory = "/home/cheer";
    home.stateVersion = "26.11";

    # Have Home Manager manage itself.
    programs.home-manager.enable = true;

    services.flatpak.packages = [
      "io.github.TeamWheelWizard.WheelWizard"
    ];

    home.packages = [ pkgs.marktext ];

    # Enable shell(s) for user.
    my.shellConfigs = {
      enabled = [
        "fish"
        "nushell"
      ];
      useStarship = true;
    };
  };
}
