-- Rex "Cathode Amber" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#140f08',  -- source.background
  fg        = '#f0c88a',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#18130d',  -- surface
  bg_edge2  = '#241f18',  -- surfaceRaised
  bg_mid    = '#3a2f1e',  -- strokeSubtle
  bg_mid2   = '#51432c',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#ffe8c2',  -- tt-15
  fg_edge2  = '#ffe8c2',  -- tt-15
  fg_mid    = '#9d8259',  -- contentSecondary
  fg_mid2   = '#7c6645',  -- contentTertiary

  -- Accent
  accent    = '#ffb642',  -- accent
  accent_bg = '#332512',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e8763f',  -- ansi1
  red_bg    = '#311e10',  -- dangerContainer
  orange    = '#f49641',  -- red+yellow
  orange_bg = '#322113',  -- container ladder
  yellow    = '#ffb642',  -- ansi3
  yellow_bg = '#332512',  -- warningContainer
  green     = '#b8a83f',  -- ansi2
  green_bg  = '#2a2411',  -- successContainer
  cyan      = '#d4a852',  -- ansi6
  cyan_bg   = '#2e2310',  -- container ladder
  azure     = '#c98d4f',  -- ansi4
  azure_bg  = '#2c2012',  -- infoContainer
  blue      = '#cc8c59',  -- azure+purple
  blue_bg   = '#322113',  -- container ladder
  purple    = '#cf8a62',  -- ansi5
  purple_bg = '#332015',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#18130d'

local function retarget(group)
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false, create = false })
  if hl.fg == nil then return end
  hl.fg = pane
  vim.api.nvim_set_hl(0, group, hl)
end

vim.api.nvim_set_hl(0, 'Normal', { fg = palette.fg, bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NormalNC', { link = 'Normal' })

for _, group in ipairs({
  'BufferLineTab', 'BufferLineTabSelected', 'BufferTabpages', 'CurSearch',
  'Cursor', 'Ignore', 'IncSearch', 'MCursor', 'MasonHeader',
  'MasonHeaderSecondary', 'MasonHighlightBlock',
  'MasonHighlightBlockSecondary', 'MasonMutedBlock', 'MasonMutedBlockBold',
  'MiniHipatternsFixme', 'MiniHipatternsHack', 'MiniHipatternsNote',
  'MiniHipatternsTodo', 'MiniStatuslineModeCommand',
  'MiniStatuslineModeInsert', 'MiniStatuslineModeNormal',
  'MiniStatuslineModeOther', 'MiniStatuslineModeReplace',
  'MiniStatuslineModeVisual', 'MiniTablineModifiedCurrent',
  'MiniTablineTabpagesection', 'PounceAccept', 'PounceAcceptBest',
  'PounceGap', 'PounceMatch', 'Search', 'Sneak', 'SneakLabel', 'SneakScope',
  'Substitute', 'lCursor',
}) do retarget(group) end

vim.g.colors_name = 'cathode-amber'
