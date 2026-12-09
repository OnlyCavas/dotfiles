return {
  'nvim-orgmode/orgmode',
  event = 'VeryLazy',
  config = function()
    require('orgmode').setup({
      org_agenda_files                      = '~/org/**/*',
      org_default_notes_file                = '~/org/refile.org',
      org_startup_indented                  = false, -- virtual indent
      org_hide_leading_stars                = true, -- hide extra * visually
      org_hide_emphasis_markers             = true, -- hide / * _ etc. markers
      org_indent_mode_turns_on_hiding_stars = true, -- auto-enable hiding when indent on (default anyway)
      org_startup_folded                    = "showeverything",
      org_adapt_indentation                 = false,
    })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'org',
      callback = function()
        vim.opt_local.conceallevel = 2
      end,
      group = vim.api.nvim_create_augroup('org_conceal', { clear = true }),
    })

    vim.lsp.enable('org')
  end,
}
