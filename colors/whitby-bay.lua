-- Rex "Whitby Bay" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#272a38',  -- source.background
  fg        = '#f7f7ee',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#2c2f3c',  -- surface
  bg_edge2  = '#393c4a',  -- surfaceRaised
  bg_mid    = '#474a56',  -- strokeSubtle
  bg_mid2   = '#5b5e67',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#fdfdfa',  -- tt-15
  fg_edge2  = '#fdfdfa',  -- tt-15
  fg_mid    = '#a4a6a7',  -- contentSecondary
  fg_mid2   = '#84868b',  -- contentTertiary

  -- Accent
  accent    = '#b696f7',  -- accent
  accent_bg = '#3b3a53',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ff5d57',  -- ansi1
  red_bg    = '#473843',  -- dangerContainer
  orange    = '#ffad70',  -- red+yellow
  orange_bg = '#4c3c31',  -- container ladder
  yellow    = '#f5f28a',  -- ansi3
  yellow_bg = '#434647',  -- warningContainer
  green     = '#4df08a',  -- ansi2
  green_bg  = '#314646',  -- successContainer
  cyan      = '#90ecf6',  -- ansi6
  cyan_bg   = '#2d4447',  -- container ladder
  azure     = '#b696f7',  -- ansi4
  azure_bg  = '#3b3a53',  -- infoContainer
  blue      = '#dc8ce4',  -- azure+purple
  blue_bg   = '#473b49',  -- container ladder
  purple    = '#ff7ed1',  -- ansi5
  purple_bg = '#4b3a44',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#2c2f3c'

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

vim.g.colors_name = 'whitby-bay'
