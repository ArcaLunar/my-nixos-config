{ pkgs, ... }: {
  # mpv: primary player, native Wayland via gpu-next with hardware decoding
  programs.mpv = {
    enable = true;
    config = {
      vo = "gpu-next";
      hwdec = "auto-safe";
      profile = "gpu-hq";
      save-position-on-quit = true;
    };
    scripts = [ pkgs.mpvScripts.uosc ];
  };

  # GUI player built on mpv (Qt/QML, good Wayland support)
  home.packages = with pkgs; [
    haruna
  ];
}
