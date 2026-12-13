{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "anthrosevka-mono";
  version = "0.4.0";

  src = fetchzip {
    url = "https://github.com/nanxstats/anthrosevka/releases/download/v${finalAttrs.version}/AnthrosevkaMono.zip";
    # The archive has the fonts at its root, with no enclosing directory.
    stripRoot = false;
    hash = "sha256-vMdTPFXH9D6JnTJDmMsoTgKUmsNuWAgtya+n0umW57I=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 *.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Iosevka custom build inspired by Anthropic Mono";
    homepage = "https://github.com/nanxstats/anthrosevka";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
