{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "chill-zhuo-kai";
  version = "1.300";

  src = fetchurl {
    url = "https://github.com/Warren2060/ChillZhuoKai/releases/download/v${finalAttrs.version}/ChillZhuoKai_R.ttf";
    hash = "sha256-cB9ijUIfKMbN5B3SPIwJmP+tb+UG2YarcOhAWzNUu5E=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 "$src" $out/share/fonts/truetype/ChillZhuoKai_R.ttf
    runHook postInstall
  '';

  meta = {
    description = "ChillZhuoKai (寒拙楷), a loose handwritten Kai font with Simplified Chinese support";
    homepage = "https://github.com/Warren2060/ChillZhuoKai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
