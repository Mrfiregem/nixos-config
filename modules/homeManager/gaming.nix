{ self, ... }:

{
  flake.modules.homeManager.gaming = { pkgs, ... }: {
    programs = {
      retroarch = {
        enable = true;
        cores = {
          mgba.enable = true; # Game Boy Advance
          melondsds.enable = true; # Nintendo DS
          azahar = {
            enable = true; # Nintendo 3DS
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.libretro-azahar;
          };
          pcsx2.enable = true; # Playstation 2
        };
      };

      prismlauncher.enable = true;
    };
  };
}
