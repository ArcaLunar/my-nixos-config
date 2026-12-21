{ ... }: {
  programs.nixvim = {
    plugins.lspconfig.enable = true;

    lsp = {
      servers = {
        nixd = {
          enable = true;
          package = null;
          config.settings.nixd = {
            formatting.command = [ "nixfmt" ];
            nixpkgs.expr = "import (builtins.getFlake \"/home/koishi/nixos-config\").inputs.nixpkgs { }";
            options.nixos.expr = "(builtins.getFlake \"/home/koishi/nixos-config\").nixosConfigurations.komeiji.options";
          };
        };
        taplo = {
          enable = true;
          package = null;
        };
        bashls = {
          enable = true;
          package = null;
        };
        clangd = {
          enable = true;
          package = null;
        };
        gopls = {
          enable = true;
          package = null;
        };
        basedpyright = {
          enable = true;
          package = null;
        };
        rust_analyzer = {
          enable = true;
          package = null;
        };
        zls = {
          enable = true;
          package = null;
        };
        ts_ls = {
          enable = true;
          package = null;
        };
        hls = {
          enable = true;
          package = null;
        };
        fish_lsp = {
          enable = true;
          package = null;
        };
        ols = {
          enable = true;
          package = null;
        };
        cmake = {
          enable = true;
          package = null;
        };
        tinymist = {
          enable = true;
          package = null;
        };
        stylua = {
          enable = true;
          package = null;
        };
        lua_ls = {
          enable = true;
          package = null;
          config = {
            settings.Lua = {
              format.enable = false;
              runtime = {
                version = "LuaJIT";
                path = [
                  "lua/?.lua"
                  "lua/?/init.lua"
                ];
              };
              workspace = {
                checkThirdParty = false;
                library.__raw = "vim.api.nvim_get_runtime_file('', true)";
              };
            };
            on_init.__raw = ''
              function(client)
                client.server_capabilities.documentFormattingProvider = false

                if client.workspace_folders then
                  local path = client.workspace_folders[1].name
                  if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then
                    return
                  end
                end

                local current_settings = client.config.settings
                client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
                  runtime = {
                    version = 'LuaJIT',
                    path = { 'lua/?.lua', 'lua/?/init.lua' },
                  },
                  workspace = {
                    checkThirdParty = false,
                    library = vim.api.nvim_get_runtime_file("", true),
                  },
                })
              end
            '';
          };
        };
      };

      keymaps = [
        {
          key = "grn";
          action = "<cmd>lua vim.lsp.buf.rename()<cr>";
          options.desc = "LSP: [R]e[n]ame";
        }
        {
          key = "gra";
          mode = [
            "n"
            "x"
          ];
          action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
          options.desc = "LSP: [G]oto Code [A]ction";
        }
        {
          key = "grD";
          action = "<cmd>lua vim.lsp.buf.declaration()<cr>";
          options.desc = "LSP: [G]oto [D]eclaration";
        }
        {
          key = "grr";
          action = "<cmd>lua require('telescope.builtin').lsp_references()<cr>";
          options.desc = "[G]oto [R]eferences";
        }
        {
          key = "gri";
          action = "<cmd>lua require('telescope.builtin').lsp_implementations()<cr>";
          options.desc = "[G]oto [I]mplementation";
        }
        {
          key = "grd";
          action = "<cmd>lua require('telescope.builtin').lsp_definitions()<cr>";
          options.desc = "[G]oto [D]efinition";
        }
        {
          key = "gO";
          action = "<cmd>lua require('telescope.builtin').lsp_document_symbols()<cr>";
          options.desc = "Open Document Symbols";
        }
        {
          key = "gW";
          action = "<cmd>lua require('telescope.builtin').lsp_dynamic_workspace_symbols()<cr>";
          options.desc = "Open Workspace Symbols";
        }
        {
          key = "grt";
          action = "<cmd>lua require('telescope.builtin').lsp_type_definitions()<cr>";
          options.desc = "[G]oto [T]ype Definition";
        }
        {
          key = "<leader>th";
          action.__raw = "function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })) end";
          options.desc = "[T]oggle Inlay [H]ints";
        }
      ];

      onAttach = ''
        if client and client:supports_method('textDocument/documentHighlight', bufnr) then
          local highlight_augroup = vim.api.nvim_create_augroup('nixvim_lsp_highlight_' .. bufnr, { clear = true })

          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
          })

          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
          })
        end
      '';
    };
  };
}
