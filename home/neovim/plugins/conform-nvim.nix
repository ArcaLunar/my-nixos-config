{ ... }: {
  programs.nixvim = {
    plugins.conform-nvim = {
      enable = true;
      settings = {
        notify_on_error = false;
        format_on_save = ''
          function(bufnr)
            local enabled_filetypes = {
              -- lua = true,
              -- python = true,
            }
            if enabled_filetypes[vim.bo[bufnr].filetype] then
              return { timeout_ms = 500 }
            else
              return nil
            end
          end
        '';
        default_format_opts.lsp_format = "fallback";
        formatters_by_ft = { };
      };
    };

    keymaps = [
      {
        mode = [ "n" "v" ];
        key = "<leader>f";
        action.__raw = "function() require('conform').format { async = true } end";
        options.desc = "[F]ormat buffer";
      }
    ];
  };
}
