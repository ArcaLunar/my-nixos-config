{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "chienchia";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "Tsao-Tung";
    repo = "Chienchia";
    rev = "89f871180ca9d904875bcd917a0c06d483c7440f";
    hash = "sha256-A9iSpX1p+n8wj3HvUF1S/N7eXWP15OxSviIfFlwaBDA=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 fonts/ChienChia-F.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Chienchia (蒹葭楷), a Traditional Chinese Kai font following historical glyph standards";
    homepage = "https://github.com/Tsao-Tung/Chienchia";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
