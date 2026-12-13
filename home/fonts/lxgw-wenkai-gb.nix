{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "lxgw-wenkai-gb";
  version = "1.530";

  src = fetchzip {
    url = "https://github.com/lxgw/LxgwWenkaiGB/releases/download/v${finalAttrs.version}/lxgw-wenkai-gb-v${finalAttrs.version}.zip";
    hash = "sha256-hjt8eJTPSyJDkXIrda3urHIR0N5lgLhrWVsbTP2m2is=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "LXGW WenKai GB, a Simplified Chinese Kai font derived from Klee One";
    homepage = "https://github.com/lxgw/LxgwWenkaiGB";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
