-- Rex "Newsprint Fog" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f2f2f0',  -- source.background
  fg        = '#333331',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f5f5f3',  -- surface
  bg_edge2  = '#f7f7f5',  -- surfaceRaised
  bg_mid    = '#e3e3e1',  -- strokeSubtle
  bg_mid2   = '#cdcdcb',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#333331',  -- ansi0
  fg_edge2  = '#333331',  -- ansi0
  fg_mid    = '#696967',  -- contentSecondary
  fg_mid2   = '#858583',  -- contentTertiary

  -- Accent
  accent    = '#b3402e',  -- accent
  accent_bg = '#efe4e0',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#b3402e',  -- ansi1
  red_bg    = '#efe4e0',  -- dangerContainer
  orange    = '#a76029',  -- red+yellow
  orange_bg = '#ece5e1',  -- container ladder
  yellow    = '#987921',  -- ansi3
  yellow_bg = '#eae8e1',  -- warningContainer
  green     = '#5d7f52',  -- ansi2
  green_bg  = '#e4e7e1',  -- successContainer
  cyan      = '#4d7f7c',  -- ansi6
  cyan_bg   = '#e0e9e8',  -- container ladder
  azure     = '#4f6d94',  -- ansi4
  azure_bg  = '#e6e8e9',  -- infoContainer
  blue      = '#6d678a',  -- azure+purple
  blue_bg   = '#e7e6ed',  -- container ladder
  purple    = '#85607f',  -- ansi5
  purple_bg = '#ebe5ea',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#f5f5f3'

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

vim.g.colors_name = 'newsprint-fog'
