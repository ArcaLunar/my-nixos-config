{ pkgs, ... }:

{
  home.packages = with pkgs; [
    vesktop
    # 如需官方客户端可改为：
    # (discord.override { withVencord = true; })
  ];

  # 可选：若发现 Vesktop 无法调出 Fcitx5 或需要单独走代理，取消下方注释
  # xdg.desktopEntries.vesktop = {
  #   name = "Vesktop";
  #   exec = "vesktop --enable-wayland-ime --wayland-text-input-version=3 %U";
  #   # 如未开 TUN 模式、需走本地代理可追加：--proxy-server=http://127.0.0.1:7897
  #   icon = "vesktop";
  #   terminal = false;
  #   categories = [ "Network" "InstantMessaging" ];
  # };
}
