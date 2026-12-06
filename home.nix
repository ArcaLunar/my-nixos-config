{ pkgs, ... }: {
  home.username = "koishi";
  home.homeDirectory = "/home/koishi";
  home.stateVersion = "26.11";

  # foot terminal server
  programs.foot = {
    enable = true;
    server.enable = true;
    settings = {
      main = {
        font = "JetbrainsMono Nerd Font:size=12";
      };
    };
  };

  # User packages
  home.packages = with pkgs; [
    ripgrep
    fd
    btop
    fastfetch
  ];
}
