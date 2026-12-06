{ pkgs, ... }: {
  # Terminal file manager, yazi
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";

    # import plugins from nixpkgs
    plugins = {
      git = pkgs.yaziPlugins.git;
      full-border = pkgs.yaziPlugins.full-border;
    };

    # register Git plugin
    settings = {
      plugin.prepend_fetchers = [
        {
          id = "git";
          url = "*";
          run = "git";
        }
        {
          id = "git";
          url = "*/";
          run = "git";
        }
      ];
    };

    initLua = ''
      require("full-border"):setup {
        type = ui.Border.ROUNDED,
      }

      require("git").setup()
    '';
  };
}
