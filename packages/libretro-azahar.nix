{
  fetchzip,
  lib,
  stdenv,

  cmake,
  pkg-config,

  python3,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "libretro-azahar";
  version = "2127.1.1";

  src = fetchzip {
    url = "https://github.com/azahar-emu/azahar/releases/download/${finalAttrs.version}/azahar-unified-source-${finalAttrs.version}.tar.xz";
    hash = "sha256-BWr+vPMFfwXcTQYAum+r9bsgiKf/GeJ4iB6784quLsI=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [ python3 ];

  cmakeFlags = [
    "-DENABLE_LIBRETRO=ON"
    "-DENABLE_LTO=OFF"
    "-DENABLE_TESTS=OFF"
    "-Wno-author"
  ];

  installPhase = ''
    runHook preInstall

    install -Dm755 "$(find . -type f -name 'azahar_libretro.so' -print -quit)" \
      "$out/lib/retroarch/cores/azahar_libretro.so"

    runHook postInstall
  '';

  passthru = {
    core = "azahar";
    libretroCore = "/lib/retroarch/cores";
  };

  meta = {
    description = "An open-source 3DS emulator project based on Citra.";
    homepage = "https://azahar-emu.org/";
    license = lib.licenses.gpl3;
  };
})
