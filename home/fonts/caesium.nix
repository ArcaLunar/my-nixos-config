{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "caesium";
  version = "2.003";

  src = fetchFromGitHub {
    owner = "alphaArgon";
    repo = "Caesium";
    rev = "v${finalAttrs.version}";
    hash = "sha256-GeBUEtx0Oj9SLILzY/q9eeWO1neBYkPdY3UAKYTM5G4=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm644 exported/static/*.ttf -t $out/share/fonts/truetype
    install -Dm644 exported/variable/*.ttf -t $out/share/fonts/truetype
    runHook postInstall
  '';

  meta = {
    description = "Cursive submono font for programming, forked from Cascadia Code";
    homepage = "https://github.com/alphaArgon/Caesium";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
})
