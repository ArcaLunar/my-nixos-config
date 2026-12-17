{ ... }: {
  programs.nixvim.plugins.which-key = {
    enable = true;
    settings = {
      delay = 0;
      icons.mappings = true;
      spec = [
        { __unkeyed-1 = "<leader>s"; group = "[S]earch"; mode = [ "n" "v" ]; }
        { __unkeyed-1 = "<leader>t"; group = "[T]oggle"; }
        { __unkeyed-1 = "<leader>h"; group = "Git [H]unk"; mode = [ "n" "v" ]; }
        { __unkeyed-1 = "gr"; group = "LSP Actions"; mode = [ "n" ]; }
      ];
    };
  };
}
