{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "astalia";
  version = "0.069";

  src = fetchurl {
    url = "https://github.com/Ayaginu-Sue/Astalia/releases/download/v${finalAttrs.version}/Astalia.ttf";
    hash = "sha256-yjG+N74IZqbFVyyEFJAztUTSuZn/JIHLqdeBkizOf9g=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 "$src" $out/share/fonts/truetype/Astalia.ttf
    runHook postInstall
  '';

  meta = {
    description = "Astalia, a Traditional Chinese Klee One derivative with old-style glyphs";
    homepage = "https://github.com/Ayaginu-Sue/Astalia";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
