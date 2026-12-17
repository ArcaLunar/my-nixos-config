{ ... }: {
  programs.nixvim = {
    plugins.nvim-autopairs.enable = true;

    extraConfigLuaPost = ''
      local npairs = require('nvim-autopairs')
      local Rule = require('nvim-autopairs.rule')
      local rule = Rule("'", "'", { 'scheme', 'lisp' })
      rule:with_pair(function(opts) return false end)
      npairs.add_rules { rule }
    '';
  };
}
