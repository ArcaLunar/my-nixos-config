{
  lib,
  stdenvNoCC,
  fetchzip,
}:
let
  huokai = fetchzip {
    url = "https://github.com/Warren2060/ChillMovableType/releases/download/HuoKaiv1.000/ChillHuoKai.zip";
    stripRoot = false;
    hash = "sha256-0soNC8ARRSKi8yuhTQ/EKKXbF7p+izk3WDPYbDTjGO4=";
  };
  huosong = fetchzip {
    url = "https://github.com/Warren2060/ChillMovableType/releases/download/HuoSongv1.000/ChillHuoSong_F.zip";
    stripRoot = false;
    hash = "sha256-av9+dmiSnsUIr3buyezAHI19ouEHJp/nMuMVa0rCpxE=";
  };
  huogothic = fetchzip {
    url = "https://github.com/Warren2060/ChillMovableType/releases/download/HuoGothicv0.100/ChillHuoGothic_F.zip";
    stripRoot = false;
    hash = "sha256-DpGkZQnKiv3skMiDvBgO2EQgin+2CcgDT95Wil8s6b0=";
  };
  huofangsong = fetchzip {
    url = "https://github.com/Warren2060/ChillMovableType/releases/download/HuoFangSongv0.100/ChillHuoFangSong.zip";
    stripRoot = false;
    hash = "sha256-Dp8WBE5eBJlPq07V1bLx7P7Yy3KVB8jH+eVT/FuBE8I=";
  };
in
stdenvNoCC.mkDerivation {
  pname = "chill-movable-type";
  version = "2024-05";

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/fonts/opentype
    find ${huokai} ${huosong} ${huogothic} ${huofangsong} \
      -name '*.otf' ! -name '._*' -exec install -m644 {} $out/share/fonts/opentype/ \;
    runHook postInstall
  '';

  meta = {
    description = "Chill Movable Type (寒蝉活字系列): letterpress-style Kai, Song, Gothic and Fangsong fonts";
    homepage = "https://github.com/Warren2060/ChillMovableType";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
