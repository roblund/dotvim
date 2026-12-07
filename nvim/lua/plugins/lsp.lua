return {
  -- Mason: LSP server installer
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  -- Bridge mason <-> lspconfig
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "vue_ls",
        "ts_ls",
        "eslint",
        "cssls",
        "lua_ls",
      },
      automatic_enable = true,
    },
  },

  -- LSP configuration
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      -- Hybrid mode: ts_ls handles TS in .vue files via @vue/typescript-plugin
      local vue_ls_path = vim.fn.stdpath("data")
        .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

      vim.lsp.config("ts_ls", {
        init_options = {
          plugins = {
            {
              name = "@vue/typescript-plugin",
              location = vue_ls_path,
              languages = { "vue" },
              configNamespace = "typescript",
            },
          },
        },
        filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
      })

      -- ESLint: diagnostics + code actions only, no formatting
      vim.lsp.config("eslint", {
        settings = {
          format = false,
        },
      })

      -- LSP keybindings on attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          local references = function() require("telescope.builtin").lsp_references() end
          map("gr", references, "Find references")
          map("grr", references, "Find references")
          map("<leader>v", function()
            vim.cmd.vsplit()
            vim.lsp.buf.definition()
          end, "Go to definition in vertical split")
          map("<leader>q", vim.diagnostic.setloclist, "Diagnostics to location list")
          map("K", vim.lsp.buf.hover, "Hover documentation")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>e", vim.diagnostic.open_float, "Show diagnostic")
          map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
          map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        end,
      })
    end,
  },
}
