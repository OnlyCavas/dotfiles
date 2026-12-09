local textColor = '#8F8E8E';

require("lualine").setup {
  options = {
    theme = 'grub-box',
    globalstatus = true,
  },
  sections = {
    lualine_a = {
      {
        'mode',
        icon = '',
        separator = { left = '\u{e0b6}', right = '\u{e0b4}' },
        padding = { left = 0, right = 0 },
      }
    },
    lualine_b = {
      {
        'branch',
        icon = ' ',
        color = { bg = 'none', fg = textColor },
        separator = { left = '', right = '' },
        padding = { left = 2, right = 0 }
      },
    },
    lualine_c = {
      {
        'filename',
        separator = { left = '', right = '' },
        color = { bg = 'none', fg = textColor },
        icon = '󰝰 ',
        padding = { left = 2, right = 0 },
        path = 0,
        symbols = {
          modified = ' ●',
          readonly = '',
          unnamed = '[No Name]',
        }
      },
    },
    lualine_x = {
      {
        'diagnostics',
        sources = { 'nvim_lsp' },
        symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
        padding = { left = 1, right = 1 },
      },
      {
        function()
          local clients = vim.lsp.get_clients({ bufnr = 0 })
          if #clients == 0 then return '' end
          return clients[1].name
        end,
        icon = ' ',
        color = { bg = 'none', fg = textColor },
        padding = { left = 1, right = 2 },
      },
    },
    lualine_y = {},
    lualine_z = {
      {
        'location',
        separator = { left = '\u{e0b6}', right = '' },
        padding = { left = 0, right = 1 },
      },
      {
        'progress',
        separator = { left = '', right = '\u{e0b4}' },
        padding = { left = 0, right = 1 },
      }
    },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  extensions = {},
}
