{ lib, rustPlatform }:

let
  crate = (lib.importTOML ./Cargo.toml).package;
in

rustPlatform.buildRustPackage {
  pname = crate.name;
  version = crate.version;
  src = lib.cleanSource ./.;

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  meta = {
    description = "A simple tool to help play Yu-Gi-Oh!";
    license = lib.licenses.unlicense;
  };
}
