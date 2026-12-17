{ pkgs, ... }:
let
  token = pkgs.vimUtils.buildVimPlugin {
    name = "token";
    src = pkgs.fetchFromGitHub {
      owner = "ThorstenRhau";
      repo = "token";
      rev = "a2804b1785d859c66c7d7890bd4b1403a8f048c1";
      hash = "sha256-aQYssheBbecbUZVwGumwWA1LlYVo6B3Zt0WW+nsMaTU=";
    };
  };
in
{
  programs.nixvim = {
    extraPlugins = [ token ];
    colorscheme = "token";

    extraConfigLuaPre = ''
      require("token").setup({
        transparent = false,
        terminal_colors = true,
        dim_inactive = false,
        attributes = {
          bold = true,
          italic = true,
          underline = true,
          undercurl = true,
          strikethrough = true,
        },
        styles = {
          booleans = {},
          comments = {},
          conditionals = {},
          constants = {},
          functions = {},
          keywords = {},
          loops = {},
          numbers = {},
          operators = {},
          preprocessor = {},
          properties = {},
          strings = {},
          types = {},
          variables = {},
        },
        colors = { all = {}, dark = {}, light = {} },
        highlights = { all = {}, dark = {}, light = {} },
        plugins = {
          all = false,
          gitsigns = true,
          snacks = true,
        },
        on_colors = function(colors, background) end,
        on_highlights = function(highlights, colors, background) end,
      })
    '';
  };
}
