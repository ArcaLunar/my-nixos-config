{ ... }: {
  programs.nixvim = {
    plugins.mini = {
      enable = true;
      mockDevIcons = true;
      modules = {
        icons = { };
        ai = {
          mappings = {
            around_next = "aa";
            inside_next = "ii";
          };
          n_lines = 500;
        };
        surround = { };
        statusline = {
          use_icons = true;
        };
      };
    };

    extraConfigLuaPost = ''
      require('mini.statusline').section_location = function() return '%2l:%-2v' end
    '';
  };
}
