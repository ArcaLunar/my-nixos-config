{ pkgs, ... }:

{
  home.packages = with pkgs; [
    telegram-desktop
    # 如需更多自定义功能可替换为：
    # ayugram-desktop
  ];
}
