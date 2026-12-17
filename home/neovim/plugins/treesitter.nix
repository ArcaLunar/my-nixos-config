{ config, ... }: {
  programs.nixvim.plugins.treesitter = {
    enable = true;
    highlight.enable = true;
    indent.enable = true;
    grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
      bash
      c
      diff
      html
      lua
      luadoc
      markdown
      markdown_inline
      query
      vim
      vimdoc
      scheme
      odin
      toml
      nix
    ];
  };
}
