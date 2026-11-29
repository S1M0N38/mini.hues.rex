-- Rex "Heliotrope Haze" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#14101f',  -- source.background
  fg        = '#dcd2ee',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#181422',  -- surface
  bg_edge2  = '#24202f',  -- surfaceRaised
  bg_mid    = '#353042',  -- strokeSubtle
  bg_mid2   = '#4a4458',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f0eaf9',  -- tt-15
  fg_edge2  = '#f0eaf9',  -- tt-15
  fg_mid    = '#8d859d',  -- contentSecondary
  fg_mid2   = '#6f687f',  -- contentTertiary

  -- Accent
  accent    = '#ff7edb',  -- accent
  accent_bg = '#342039',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#f66e93',  -- ansi1
  red_bg    = '#331e30',  -- dangerContainer
  orange    = '#fb9f83',  -- red+yellow
  orange_bg = '#38231c',  -- container ladder
  yellow    = '#fdca6a',  -- ansi3
  yellow_bg = '#322a2e',  -- warningContainer
  green     = '#72e0aa',  -- ansi2
  green_bg  = '#232c33',  -- successContainer
  cyan      = '#5fd0e5',  -- ansi6
  cyan_bg   = '#122e33',  -- container ladder
  azure     = '#7a9bf5',  -- ansi4
  azure_bg  = '#23233c',  -- infoContainer
  blue      = '#a68ff4',  -- azure+purple
  blue_bg   = '#292639',  -- container ladder
  purple    = '#c980f2',  -- ansi5
  purple_bg = '#2f2435',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#181422'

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

vim.g.colors_name = 'heliotrope-haze'
