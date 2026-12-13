{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "jyunsaikaai";
  version = "0.3.1";

  src = fetchFromGitHub {
    owner = "ItMarki";
    repo = "jyunsaikaai";
    rev = "9e35c8713517762c36c84cdb5a9a9a0bdfec57b8";
    hash = "sha256-Bd4RG1wW+GkQYVTV7oNyKYO3NWHi1TNa7HecVTD40rM=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 fonts/*.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "JyunsaiKaai (芫茜雅楷), a Hong Kong-style Traditional Chinese Kai font derived from Klee One";
    homepage = "https://github.com/ItMarki/jyunsaikaai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
