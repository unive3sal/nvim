local art_path = vim.fn.stdpath('config') .. '/asciiart/two_swords.txt'
local art = vim.fn.filereadable(art_path) == 1 and vim.fn.readfile(art_path) or {}

-- Keep the motto above the recent lists when a full dashboard would scroll.
local compact = vim.o.lines < 40 and #art > 0

require'dashboard'.setup {
  theme = 'hyper',
  config = {
    week_header = {
      enable = true,
      append = compact and art or nil,
    },
    shortcut = {
      {
        desc = '󰊳 Update',
        group = '@property',
        action = 'Pckr update',
        key = 'u'
      },
      {
        icon = ' ',
        icon_hl = '@variable',
        desc = 'Files',
        group = 'Label',
        action = 'FzfLua files',
        key = 'f',
      },
      {
        desc = ' Grep',
        group = 'DiagnosticHint',
        action = 'FzfLua live_grep',
        key = 'g',
      },
    },
    packages = {
      enable = not compact,
    },
    project = {
      action = 'FzfLua files ',
    },
    footer = compact and {} or art,
  },
}
