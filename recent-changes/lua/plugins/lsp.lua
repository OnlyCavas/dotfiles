return {
  -- LSP Installer
  {
    "williamboman/mason.nvim",
    enabled = true,
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    },
  },

  -- Mason-LSP bridge
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      automatic_installation = false,
    },
  },

  -- Lsp Loading UI
  {
    "j-hui/fidget.nvim",
    opts = {
      notification = {
        window = {
          winblend = 0,
        },
      },
    },
  },

  -- Inline suggestions

  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "LspAttach",
    priority = 1000,
    opts = {
      preset = "ghost", -- "classic" | "modern" | "ghost" | "minimal" | "powerline" | "simple" | "amongus"
      options = {
        show_source = false,
        multilines = true,
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim"
    },
    config = function()
      local signs = {
        Error = "✘",
        Warn = "▲",
        Hint = "⚑",
        Info = "»",
      }

      vim.diagnostic.config({
        virtual_text = false,
        -- virtual_text = {
        --   prefix = "●",
        --   source = "if_many",
        -- },
        signs = true,
        underline = true,
        update_in_insert = true,
        severity_sort = true,
        float = {
          border = "rounded",
          header = "",
          prefix = function(diag)
            local icons = { [1] = "✘ ", [2] = "▲ ", [3] = "⚑ ", [4] = "» " }
            local hl = "DiagnosticFloating" .. vim.diagnostic.severity[diag.severity]
            return icons[diag.severity] or "  ", hl
          end,
          max_width = 80,
          max_height = 20,
          focusable = true,
          wrap = true,
        },
      })

      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
      end

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = vim.tbl_deep_extend(
        'force',
        capabilities,
        require('blink.cmp').get_lsp_capabilities()
      )

      vim.lsp.config("*", {
        capabilities = capabilities,
      })
    end,
  },
  { import = "languages" }
}
