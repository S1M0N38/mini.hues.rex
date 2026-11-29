-- Rex "Nocturne Rose" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#191216',  -- source.background
  fg        = '#e2cdd6',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1d161a',  -- surface
  bg_edge2  = '#292226',  -- surfaceRaised
  bg_mid    = '#3b3237',  -- strokeSubtle
  bg_mid2   = '#51454b',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f5e9ee',  -- tt-15
  fg_edge2  = '#f5e9ee',  -- tt-15
  fg_mid    = '#96868d',  -- contentSecondary
  fg_mid2   = '#786a70',  -- contentTertiary

  -- Accent
  accent    = '#f27fa5',  -- accent
  accent_bg = '#36222a',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ec6d8b',  -- ansi1
  red_bg    = '#362026',  -- dangerContainer
  orange    = '#e78f83',  -- red+yellow
  orange_bg = '#332422',  -- container ladder
  yellow    = '#dfae79',  -- ansi3
  yellow_bg = '#342725',  -- warningContainer
  green     = '#8cba92',  -- ansi2
  green_bg  = '#2a2927',  -- successContainer
  cyan      = '#83b7b2',  -- ansi6
  cyan_bg   = '#1b2c2b',  -- container ladder
  azure     = '#8f95d6',  -- ansi4
  azure_bg  = '#2a2430',  -- infoContainer
  blue      = '#b08ecb',  -- azure+purple
  blue_bg   = '#2c2631',  -- container ladder
  purple    = '#cd85c0',  -- ansi5
  purple_bg = '#30242d',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#1d161a'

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

vim.g.colors_name = 'nocturne-rose'
