return {
  -- colorscheme
  {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
      require('rose-pine').setup({
        variant = "pine",

        styles = {
          bold = true,
          italic = false,
          transparency = true,
        },
      })

      vim.cmd("colorscheme rose-pine")
    end
  },

  -- statusbar
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      'nvim-tree/nvim-web-devicons',
    },
    config = function()
      -- require("custom.statusline")
      require("custom.another")

      vim.opt.laststatus = 3
      vim.opt.cmdheight = 0
    end
  },

  -- ident-lines
  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = false,
    main = "ibl",
    ---@module "ibl"
    ---@type ibl.config
    opts = {
      indent = {
        -- char = "╎",
        char = "┃",
      },
      scope = {
        enabled = true,
        show_start = false,
        show_end = false,
      },
      exclude = {
        filetypes = {
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "Trouble",
          "lazy",
          "mason",
          "notify",
          "toggleterm",
          "lazyterm",
        },
      },
    },
    config = function(_, opts)
      require("ibl").setup(opts)

      -- vim.api.nvim_set_hl(0, "IblIndent", { fg = "#5c4d7d" })
      -- vim.api.nvim_set_hl(0, "IblScope", { fg = "#9d7cd8" })
    end,
  }
}
