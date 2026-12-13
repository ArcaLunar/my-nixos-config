{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "chill-kai";
  version = "2.000";

  src = fetchzip {
    url = "https://github.com/Warren2060/Chillkai/releases/download/v${finalAttrs.version}/ChillKai.zip";
    # The archive has both ChillKai/ and __MACOSX/ at its root.
    stripRoot = false;
    hash = "sha256-G470rSI3BU3M8e2Egn6x30EVTKbKtBUwAFLC1vpHkZI=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 ChillKai/ChillKai.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "ChillKai (寒蝉正楷体), a Kai font optimized for mixed Chinese/Western typesetting";
    homepage = "https://github.com/Warren2060/Chillkai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
