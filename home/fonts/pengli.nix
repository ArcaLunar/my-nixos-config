{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "pengli-wenkai";
  version = "1.034";

  src = fetchurl {
    url = "https://github.com/lxgw/Pengli/releases/download/v${finalAttrs.version}/PengliWenKai-Regular.ttf";
    hash = "sha256-6CyUaRZSb20wuPzNE3wnaLAqA4E7Nn1Mh7iOwTV1DRo=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 "$src" $out/share/fonts/truetype/PengliWenKai-Regular.ttf
    runHook postInstall
  '';

  meta = {
    description = "Pengli WenKai (彭蠡文楷), an old-glyph LXGW WenKai derivative";
    homepage = "https://github.com/lxgw/Pengli";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
