{ lib, rustPlatform }:

rustPlatform.buildRustPackage (final: {
  pname = "ygo";
  version = "2.0.0";
  src = ./.;
  cargoHash = "sha256-lZ+N+TliDb1HZB9IZX4Y81j82I2tE3hr+48hsnmvUyk=";
  meta = {
    description = "A simple tool to help play Yu-Gi-Oh!";
    license = lib.licenses.unlicense;
  };
})
