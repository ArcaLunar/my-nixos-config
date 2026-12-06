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
          group = "git";
          url = "*";
          run = "git";
        }
        {
          group = "git";
          url = "*/";
          run = "git";
        }
      ];
    };

    initLua = ''
      require("full-border"):setup {
        set = "rounded",
      }

      require("git"):setup {
        order = 1500,
      }
    '';
  };
}
