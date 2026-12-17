{ ... }: {
  programs.nixvim.plugins.lint = {
    enable = true;
    lintersByFt = {
      markdown = [ "markdownlint" ];
    };
    autoCmd = {
      event = [ "BufEnter" "BufWritePost" "InsertLeave" ];
      callback.__raw = ''
        function()
          if vim.bo.modifiable then
            require('lint').try_lint()
          end
        end
      '';
    };
  };
}
