{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "fusion-kai";
  version = "24.134";

  src = fetchFromGitHub {
    owner = "lxgw";
    repo = "FusionKai";
    rev = "v${finalAttrs.version}";
    hash = "sha256-pEISoFEsv8SJOGa2ud/nV1yvl8T9kakfKENu3mfYA5A=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 FusionKaiJ-Regular.ttf FusionKaiT-Regular.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Fusion Kai (缝合楷), a merged Klee One derivative with regional glyph variants";
    homepage = "https://github.com/lxgw/FusionKai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
