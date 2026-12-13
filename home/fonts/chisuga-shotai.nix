{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "chisuga-shotai";
  version = "0.2.12";

  src = fetchurl {
    url = "https://github.com/ChisugaMaeka/Chisuga-Shotai/releases/download/v${finalAttrs.version}/ChisugaShotai_Regular0.2.12.1.ttf";
    hash = "sha256-Ded07ZVOz5/wrx8LZSIyqYJO2Tt30ctEH4N+d3ApAEw=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 "$src" $out/share/fonts/truetype/ChisugaShotai-Regular.ttf
    runHook postInstall
  '';

  meta = {
    description = "Chisuga Shotai, a Japanese old-style Klee One derivative";
    homepage = "https://github.com/ChisugaMaeka/Chisuga-Shotai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
