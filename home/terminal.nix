{ ... }: {
  # foot terminal server
  programs.foot = {
    enable = true;
    server.enable = true;
    settings = {
      main = {
        font = "MD IO:size=10,Fixedsys Excelsior 3.01:pixelsize=15.5,JetbrainsMono Nerd Font:size=10,LXGW Wenkai Mono:size=10";
        # font = "PxPlus IBM VGA 8x16:pixelsize=16,JetbrainsMono Nerd Font:size=10.5,LXGW Wenkai Mono:size=10.5";
      };
      cursor = {
        style = "underline";
        blink = "yes";
      };
    };
  };
}
