{
  lib,
  stdenvNoCC,
  fetchurl,
}:
let
  sources = {
    "PlanKaiA-JP" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiA-JP.ttf";
      hash = "sha256-qw8pflPLkh0/tktDfjNXTHyycHjOYZMpn4pIlbzfcxQ=";
    };
    "PlanKaiA-SC" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiA-SC.ttf";
      hash = "sha256-VYneT85+kqzimp1WK8u1IhTgm3pD696s+CjVGryZnFU=";
    };
    "PlanKaiB-JP" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiB-JP.ttf";
      hash = "sha256-vO/RLtHfOq/1cSOfYhuqJd8882AMl5ucFCAhSBiNZwI=";
    };
    "PlanKaiB-SC" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiB-SC.ttf";
      hash = "sha256-v9kVeF5q/KpbQ6AWg+Jt6+ZhNYYtBUqJl+xswJXW27Q=";
    };
    "PlanKaiG-JP" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiG-JP.ttf";
      hash = "sha256-PqvtdEInvD+Be3bx/XUTcuiHg3WaoVv4uo+EZa5lTCY=";
    };
    "PlanKaiG-SC" = fetchurl {
      url = "https://github.com/Des-Magmeta/PlanKai/releases/download/v0.020/PlanKaiG-SC.ttf";
      hash = "sha256-ImXiJTg024qRSl01Oqpwx/gnvsYV8GPY61inB54ozBM=";
    };
  };
in
stdenvNoCC.mkDerivation {
  pname = "plan-kai";
  version = "0.020";

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 ${sources."PlanKaiA-JP"} $out/share/fonts/truetype/PlanKaiA-JP.ttf
    install -Dm644 ${sources."PlanKaiA-SC"} $out/share/fonts/truetype/PlanKaiA-SC.ttf
    install -Dm644 ${sources."PlanKaiB-JP"} $out/share/fonts/truetype/PlanKaiB-JP.ttf
    install -Dm644 ${sources."PlanKaiB-SC"} $out/share/fonts/truetype/PlanKaiB-SC.ttf
    install -Dm644 ${sources."PlanKaiG-JP"} $out/share/fonts/truetype/PlanKaiG-JP.ttf
    install -Dm644 ${sources."PlanKaiG-SC"} $out/share/fonts/truetype/PlanKaiG-SC.ttf
    runHook postInstall
  '';

  meta = {
    description = "PlanKai (计划楷), a Klee One derivative focused on CJK Extension ideographs";
    homepage = "https://github.com/Des-Magmeta/PlanKai";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
