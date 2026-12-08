{ self, ... }:

{
  flake.modules.homeManager.gaming = { pkgs, lib, ... }: {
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

    xdg.configFile =
      let
        thumbnail_systems = {
          "Nintendo_-_Nintendo_DS" = {
            rev = "a119dcab8fa04c9974b9c229eda824318d923322";
            hash = "sha256-dBxojT6sHSctAVEQTOojzftej4qcUb8H8YBaKQkVTos=";
          };
          "Nintendo_-_Nintendo_3DS" = {
            rev = "a1e242aca9d194ba7c168e38e14c637ff206189f";
            hash = "sha256-BNm3+r+o4ECmBdU1dfFXdSUH+t+1jCkqW98KHqgjx1A=";
          };
          "Nintendo_-_Game_Boy_Advance" = {
            rev = "23b8665408e767fd3220bfb83fd5ad8dfe1a9aa1";
            hash = "sha256-byoLcsfpPimz8aNNvjCF/DAXLxA5VRek6JN5BbtSZS0=";
          };
          "Nintendo_-_Game_Boy_Color" = {
            rev = "0931985ba8a3a9f38fb87f006611a13dc094260f";
            hash = "sha256-t4VyeWYqz0yzaS3+78JZ1v8JFb8YkVywS20AXftwLZU=";
          };
          "Sony_-_PlayStation_2" = {
            rev = "1d6cd9fbf74246375163986570c06e01f1b8f014";
            hash = "sha256-QIoHw/zNZjqozvMArM7wJXe3wXfAtNWwcbfgcXNIBwc=";
          };
        };
      in
      lib.mapAttrs' (
        repo:
        { rev, hash }:
        lib.nameValuePair "retroarch/thumbnails/${builtins.replaceStrings [ "_" ] [ " " ] repo}" {
          source = pkgs.fetchFromGitHub {
            owner = "libretro-thumbnails";
            inherit repo rev hash;
          };
        }
      ) thumbnail_systems;
  };
}
