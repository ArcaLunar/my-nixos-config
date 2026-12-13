{ lib, stdenvNoCC }:
stdenvNoCC.mkDerivation {
  pname = "md-io";
  version = "local";

  src = ./ttf/md-io;
  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/truetype
    # Only the .ttf files are installed; the directory also contains .woff2.
    find "$src" -maxdepth 1 -name '*.ttf' \
      -exec install -m644 {} $out/share/fonts/truetype/ \;
    runHook postInstall
  '';

  meta = {
    description = "MD IO programming font (local font files)";
    platforms = lib.platforms.all;
  };
}
