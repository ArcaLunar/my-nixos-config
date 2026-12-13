{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "iansui";
  version = "1.020";

  src = fetchzip {
    url = "https://github.com/ButTaiwan/iansui/releases/download/v${finalAttrs.version}/iansui.zip";
    # Flat archive: the font and OFL.txt are at the root.
    stripRoot = false;
    hash = "sha256-NJsE0QcpPHBmB+mJkmHLihlXiH2is3Oz0vP2HdXl7eE=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Iansui (芫荽), a Traditional Chinese Kai font derived from Klee One";
    homepage = "https://github.com/ButTaiwan/iansui";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
