{ inputs, ... }: {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;

    settings = {
      wallpaper.enabled = true;
      backdrop = {
        enabled = true;
      };
      brightness = {
        enable_ddcutil = true;
      };
    };
  };
}
