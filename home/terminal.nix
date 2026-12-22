{ ... }: {
  # foot terminal server
  programs.foot = {
    enable = true;
    server.enable = true;
    settings = {
      main = {
        font = "Lilex Nerd Font Mono:size=10,JetbrainsMono Nerd Font:size=10,LXGW Wenkai Mono:size=10";
        # font = "PxPlus IBM VGA 8x16:pixelsize=16,JetbrainsMono Nerd Font:size=10.5,LXGW Wenkai Mono:size=10.5";
      };
      cursor = {
        style = "underline";
        blink = "yes";
      };
    };
  };
}
