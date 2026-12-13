{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "lxgw-zhenkai";
  version = "0.828";

  src = fetchurl {
    url = "https://github.com/lxgw/LxgwZhenKai/releases/download/v${finalAttrs.version}/LXGWZhenKaiSlabGB-Regular.ttf";
    hash = "sha256-AID3TZhvXyMrrZgVyUf6aJFu3PF8P/uvai9yAhMSA0w=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 "$src" $out/share/fonts/truetype/LXGWZhenKaiSlabGB-Regular.ttf
    runHook postInstall
  '';

  meta = {
    description = "LXGW ZhenKai (霞鹜臻楷), a bold AI-assisted derivative of LXGW WenKai";
    homepage = "https://github.com/lxgw/LxgwZhenKai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
