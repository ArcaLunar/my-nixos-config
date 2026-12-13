{ lib, stdenvNoCC }:
stdenvNoCC.mkDerivation {
  pname = "operator-mono";
  version = "local";

  src = ./ttf/operator-mono;
  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/opentype
    # The "OMono" directory is an exact duplicate of "Operator Mono"; skip it.
    find "$src/Operator Mono" "$src/Operator SSm" -name '*.otf' \
      -exec install -m644 {} $out/share/fonts/opentype/ \;
    runHook postInstall
  '';

  meta = {
    description = "Operator Mono and Operator SSm (local proprietary font files)";
    platforms = lib.platforms.all;
  };
}
