{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wechat-uos
  ];

  # 局部补充输入法变量，解决 Fcitx5 waylandFrontend 模式下 XWayland 无法打中文的问题
  xdg.desktopEntries.wechat = {
    name = "WeChat";
    genericName = "WeChat";
    exec = "env QT_QPA_PLATFORM=xcb QT_IM_MODULE=fcitx XMODIFIERS=@im=fcitx ${pkgs.wechat-uos}/bin/wechat-uos %U";
    # 高分屏若偏小可改为：
    # exec = "env QT_IM_MODULE=fcitx XMODIFIERS=@im=fcitx QT_SCALE_FACTOR=1.25 wechat-uos %U";
    icon = "wechat";
    terminal = false;
    categories = [
      "Network"
      "InstantMessaging"
    ];
  };
}
