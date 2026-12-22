{
  pkgs,
  ...
}:

let
  caesium = pkgs.callPackage ./caesium.nix { };
  anthrosevka-mono = pkgs.callPackage ./anthrosevka.nix { };
  operator-mono = pkgs.callPackage ./operator-mono.nix { };
  md-io = pkgs.callPackage ./md-io.nix { };
  ioskeley-mono = pkgs.callPackage ./ioskeley-mono.nix { };

  lxgw-wenkai-gb = pkgs.callPackage ./lxgw-wenkai-gb.nix { };
  iansui = pkgs.callPackage ./iansui.nix { };
  moon-stars-kai = pkgs.callPackage ./moon-stars-kai.nix { };
  fusion-kai = pkgs.callPackage ./fusion-kai.nix { };
  lxgw-zhenkai = pkgs.callPackage ./lxgw-zhenkai.nix { };
  pengli = pkgs.callPackage ./pengli.nix { };
  chienchia = pkgs.callPackage ./chienchia.nix { };
  plan-kai = pkgs.callPackage ./plan-kai.nix { };
  jyunsaikaai = pkgs.callPackage ./jyunsaikaai.nix { };
  astalia = pkgs.callPackage ./astalia.nix { };
  chisuga-shotai = pkgs.callPackage ./chisuga-shotai.nix { };

  chill-kai = pkgs.callPackage ./chill-kai.nix { };
  chill-movable-type = pkgs.callPackage ./chill-movable-type.nix { };
  chill-zhuo-kai = pkgs.callPackage ./chill-zhuo-kai.nix { };
  yozai = pkgs.callPackage ./yozai.nix { };
in
{
  # Keep in sync with modules/desktop.nix. Steam runs inside a pressure-vessel
  # container with its own /etc/fonts/fonts.conf, so it only sees user-level
  # fontconfig config, not the NixOS system defaults. Without these aliases its
  # CJK fallback picks Maple Mono NF CN instead of LXGW WenKai.
  fonts.fontconfig.defaultFonts = {
    sansSerif = [
      "Source Sans 3"
      "LXGW Wenkai"
      "Noto Sans CJK SC"
    ];
    serif = [
      "Source Serif 4"
      "LXGW Wenkai"
      "Noto Serif CJK SC"
    ];
    monospace = [
      "JetbrainsMono Nerd Font"
      "LXGW Wenkai Mono"
      "Noto Sans Mono CJK SC"
    ];
    emoji = [ "Noto Color Emoji" ];
  };

  home.packages = with pkgs; [
    # GUI font browser / preview / metadata viewer
    font-manager

    # Migrated from modules/core.nix and modules/desktop.nix
    corefonts
    fixedsys-excelsior
    ultimate-oldschool-pc-font-pack
    lxgw-wenkai
    lxgw-wenkai-screen
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    nerd-fonts.lilex
    source-sans # Source Sans 3
    source-serif # Source Serif 4

    # Available in nixpkgs
    _0xproto # 0xProto
    sudo-font
    cascadia-code
    fira-code
    geist-font # Geist Sans + Geist Mono
    lilex # Lilex
    jetbrains-mono
    iosevka-bin
    monaspace
    commit-mono
    intel-one-mono
    hack-font # Hack
    maple-mono.NF-CN # Maple Mono NF CN (Nerd Font + CJK)
    lxgw-wenkai-tc
    lora # Lora

    # Klee One lineage (packaged in this directory)
    lxgw-wenkai-gb
    iansui # 芫荽
    moon-stars-kai # 月星楷
    fusion-kai # 缝合楷
    lxgw-zhenkai # 霞鹜臻楷
    pengli # 彭蠡文楷
    chienchia # 蒹葭楷
    plan-kai # 计划楷
    jyunsaikaai # 芫茜雅楷
    astalia
    chisuga-shotai

    # Similar style, different lineage
    chill-kai # 寒蝉正楷体
    chill-movable-type # 寒蝉活字系列
    chill-zhuo-kai # 寒拙楷
    yozai # 悠哉字体

    # Other fonts packaged in this directory
    ioskeley-mono

    # Locally supplied fonts
    caesium
    anthrosevka-mono
    operator-mono # Operator Mono + Operator SSm, local files
    md-io # local files
  ];
}
