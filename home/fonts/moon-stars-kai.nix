{
  lib,
  stdenvNoCC,
  fetchurl,
  p7zip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "moon-stars-kai";
  version = "1.105";

  src = fetchurl {
    url = "https://github.com/GuiWonder/MoonStarsKai/releases/download/${finalAttrs.version}/MoonStarsKaiTTF.7z";
    hash = "sha256-eQbvf4Z/qOtTECEcGqIQoNE06LO7ap+ulif4qW6Bbyc=";
  };

  nativeBuildInputs = [ p7zip ];

  unpackPhase = ''
    runHook preUnpack
    7z x "$src"
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Moon Stars Kai (月星楷), an old-style Kai font derived from Klee One";
    homepage = "https://github.com/GuiWonder/MoonStarsKai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
