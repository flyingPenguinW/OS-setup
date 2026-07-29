 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#111415',
    base02 = '#1b1d1f',
    base03 = '#8a9296',
    base04 = '#c0c8cc',
    base05 = '#e2e2e4',
    base06 = '#e2e2e4',
    base07 = '#e2e2e4',
    base08 = '#ffb4ab',
    base09 = '#dabcea',
    base0A = '#b6c9d3',
    base0B = '#9bcee4',
    base0C = '#dabcea',
    base0D = '#9bcee4',
    base0E = '#b6c9d3',
    base0F = '#93000a',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#e2e2e4',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#8a9296',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e2e2e4',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#8a9296',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#9bcee4',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#c0c8cc',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#9bcee4' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#b6c9d3' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#dabcea' })
  hi('TelescopeSelection',      { fg = '#e2e2e4',          bg = '#1b1d1f' })
  hi('TelescopeSelectionCaret', { fg = '#9bcee4',             bg = '#1b1d1f' })
  hi('TelescopeMatching',       { fg = '#9bcee4',             bold = true })
end

 -- Register a signal handler for SIGUSR1 (matugen updates)
 local signal = vim.uv.new_signal()
 signal:start(
   'sigusr1',
   vim.schedule_wrap(function()
     package.loaded['matugen'] = nil
     require('matugen').setup()
   end)
 )

 return M
