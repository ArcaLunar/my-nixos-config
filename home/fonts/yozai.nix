{
  lib,
  stdenvNoCC,
  fetchurl,
}:
let
  sources = {
    "Yozai-Light" = fetchurl {
      url = "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Light.ttf";
      hash = "sha256-DvyEMwiBDATsOU2K8n0Ica2jqcxIYKImq96Iobxns70=";
    };
    "Yozai-Medium" = fetchurl {
      url = "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Medium.ttf";
      hash = "sha256-BfUPJStFGX0NYUikq8PjfHzUz98DyVW1fCXVPZJPg18=";
    };
    "Yozai-Regular" = fetchurl {
      url = "https://github.com/lxgw/yozai-font/releases/download/v0.868/Yozai-Regular.ttf";
      hash = "sha256-JQcZmKD+anL1TCNecUmG0lljPl/2cLGiteJkOH8zFqw=";
    };
  };
in
stdenvNoCC.mkDerivation {
  pname = "yozai";
  version = "0.868";

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 ${sources."Yozai-Light"} $out/share/fonts/truetype/Yozai-Light.ttf
    install -Dm644 ${sources."Yozai-Medium"} $out/share/fonts/truetype/Yozai-Medium.ttf
    install -Dm644 ${sources."Yozai-Regular"} $out/share/fonts/truetype/Yozai-Regular.ttf
    runHook postInstall
  '';

  meta = {
    description = "Yozai (悠哉字体), a Chinese handwriting font derived from YozFont";
    homepage = "https://github.com/lxgw/yozai-font";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
