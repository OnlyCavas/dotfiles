return {
  {
    "saghen/blink.cmp",
    version = '1.*',
    event = 'InsertEnter',
    dependencies = {"rafamadriz/friendly-snippets", "onsails/lspkind.nvim"},
    build = 'cargo +nightly build --release',
    opts = {
      keymap = {
        preset = "default",
        ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
        ['<C-e>'] = { 'hide' },
        ['<CR>'] = { 'accept', 'fallback' },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
        ["<Tab>"] = { "select_and_accept", "fallback" },
        ["<S-Tab>"] = { "snippet_forward", "fallback" },
        ["<C-S-Tab>"] = { "snippet_backward", "fallback" },
      },
      appearance = {
        use_nvim_cmp_as_default = false, -- <- i dunno it says true
        nerd_font_variant = "mono",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          snippets = {
            override = {
              resolve = function(_, item)
                item.insertText = ';' .. item.insertText
              end,

              get_trigger_characters = function(_)
                return { ';' }
              end,
            },
          },
        },
      },
      completion = {
        menu = {
          border = 'rounded', -- 'none', 'single', 'double', 'rounded', 'solid', 'shadow'
          winblend = 0,       -- Transparency (0-100)
          winhighlight =
          'Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection,Search:None',
          scrollbar = true,
          draw = {
            components = {
              kind_icon = {
                text = function(ctx)
                  return require('lspkind').symbol_map[ctx.kind] or ''
                end,
              },
            },
            columns = {
              { "label",     "label_description", gap = 1 },
              { "kind_icon", "kind",              gap = 1 },
            },
          },
        },
        list = {
          selection = {
            preselect = true,
            auto_insert = true,
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 100,
          window = {
            border = 'rounded',
            winblend = 0,
            winhighlight =
            'Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None',
          },
        },
        ghost_text = {
          enabled = true,
          show_with_menu = false,
        },
      },
      fuzzy = {
        implementation = "prefer_rust_with_warning",
        frecency = {
          enabled = false,
        },
      }
    },
    opts_extend = { "sources.default" },
  },
}
