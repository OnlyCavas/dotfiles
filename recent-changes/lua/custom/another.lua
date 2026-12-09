local c = {
  bg0    = '#191724', -- base
  bg1    = '#1f1d2e', -- surface
  bg2    = '#26233a', -- overlay
  bg3    = '#403d52', -- highlight_med
  fg1    = '#e0def4', -- text
  fg3    = '#908caa', -- subtle
  fg4    = '#6e6a86', -- muted
  red    = '#eb6f92', -- love
  green  = '#9ccfd8', -- foam
  yellow = '#f6c177', -- gold
  blue   = '#31748f', -- pine
  purple = '#c4a7e7', -- iris
  aqua   = '#ebbcba', -- rose
  orange = '#ebbcba', -- rose (no orange in rose-pine)
}

local bar = c.bg1

local theme = {
  normal = {
    a = { bg = c.red,   fg = c.bg0, gui = 'bold' },
    b = { bg = bar,      fg = c.fg3 },
    c = { bg = bar,      fg = c.fg4 },
  },
  insert   = { a = { bg = c.green,  fg = c.bg0, gui = 'bold' } },
  visual   = { a = { bg = c.purple, fg = c.bg0, gui = 'bold' } },
  replace  = { a = { bg = c.red,    fg = c.bg0, gui = 'bold' } },
  command  = { a = { bg = c.yellow, fg = c.bg0, gui = 'bold' } },
  terminal = { a = { bg = c.aqua,   fg = c.bg0, gui = 'bold' } },
  inactive = {
    a = { bg = bar, fg = c.bg3 },
    b = { bg = bar, fg = c.bg3 },
    c = { bg = bar, fg = c.bg3 },
  },
}

-- Helix-style three-letter modes
local mode_map = {
  ['NORMAL']    = 'NOR',
  ['O-PENDING'] = 'NOR',
  ['INSERT']    = 'INS',
  ['VISUAL']    = 'SEL',
  ['V-LINE']    = 'SEL',
  ['V-BLOCK']   = 'SEL',
  ['SELECT']    = 'SEL',
  ['S-LINE']    = 'SEL',
  ['S-BLOCK']   = 'SEL',
  ['REPLACE']   = 'REP',
  ['V-REPLACE'] = 'REP',
  ['COMMAND']   = 'CMD',
  ['TERMINAL']  = 'TER',
  ['EX']        = 'CMD',
  ['MORE']      = 'CMD',
  ['CONFIRM']   = 'CMD',
  ['SHELL']     = 'SHL',
}

-- Helix shows selection size; vim doesn't, so build it
local function selections()
  local m = vim.fn.mode()
  if m ~= 'v' and m ~= 'V' and m ~= '\22' then return '' end
  local wc = vim.fn.wordcount()
  if m == 'V' then
    local n = math.abs(vim.fn.line('v') - vim.fn.line('.')) + 1
    return n .. ' lines'
  end
  return (wc.visual_chars or 0) .. ' sel'
end

local function lsp_name()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then return '' end
  return clients[1].name
end

require("lualine").setup {
  options = {
    theme = theme,
    globalstatus = true,
    component_separators = '',
    section_separators = '',
  },
  sections = {
    lualine_a = {
      {
        'mode',
        fmt = function(s) return mode_map[s] or s:sub(1, 3) end,
        padding = { left = 1, right = 1 },
      },
    },
    lualine_b = {
      { 'branch', icon = '', padding = { left = 2, right = 0 } },
    },
    lualine_c = {
      {
        'filename',
        path = 1,
        padding = { left = 2, right = 0 },
        symbols = {
          modified = ' ●',
          readonly = ' ',
          unnamed  = '[scratch]',
        },
      },
    },
    lualine_x = {
      {
        'diagnostics',
        sources = { 'nvim_lsp' },
        symbols = { error = '● ', warn = '● ', info = '● ', hint = '● ' },
        diagnostics_color = {
          error = { fg = c.red },
          warn  = { fg = c.yellow },
          info  = { fg = c.blue },
          hint  = { fg = c.aqua },
        },
        padding = { left = 1, right = 2 },
      },
      { lsp_name, padding = { left = 0, right = 2 } },
      { selections, padding = { left = 0, right = 2 } },
    },
    lualine_y = {
      { 'encoding', padding = { left = 0, right = 2 } },
      { 'filetype', icons_enabled = false, padding = { left = 0, right = 2 } },
    },
    lualine_z = {
      {
        'location',
        fmt = function(s) return (s:gsub('%s+', '')) end,
        padding = { left = 1, right = 1 },
      },
    },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { { 'filename', path = 1 } },
    lualine_x = {},
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  extensions = {},
}
