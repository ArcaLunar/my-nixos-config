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
        font = "Fixedsys Excelsior 3.01:pixelsize=16,JetbrainsMono Nerd Font:size=10.5,LXGW Wenkai Mono:size=10.5";
        # font = "PxPlus IBM VGA 8x16:pixelsize=16,JetbrainsMono Nerd Font:size=10.5,LXGW Wenkai Mono:size=10.5";
      };
      cursor = {
        style = "underline";
	blink = "yes";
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
