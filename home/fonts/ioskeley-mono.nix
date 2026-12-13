{
  lib,
  stdenvNoCC,
  fetchzip,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "ioskeley-mono";
  version = "2.2.0";

  src = fetchzip {
    url = "https://github.com/ahatem/IoskeleyMono/releases/download/v${finalAttrs.version}/IoskeleyMono.zip";
    hash = "sha256-kZjfHO6jgTxvoO8IY1vbVOfwfyOK+G7yMvBHAbWQJTA=";
    # The archive has two top-level directories (Normal and SemiCondensed).
    stripRoot = false;
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/truetype
    # The archive ships Hinted and Unhinted builds with identical family and
    # style names; install only Unhinted to avoid duplicate font entries.
    find "$src" -path '*/Unhinted/*.ttf' \
      -exec install -m644 {} $out/share/fonts/truetype/ \;
    runHook postInstall
  '';

  meta = {
    description = "Ioskeley Mono, a compact Iosevka-based programming typeface";
    homepage = "https://github.com/ahatem/IoskeleyMono";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
