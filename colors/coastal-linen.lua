-- Rex "Coastal Linen" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#faf6ee',  -- source.background
  fg        = '#3d4652',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fbf8f2',  -- surface
  bg_edge2  = '#fcfaf5',  -- surfaceRaised
  bg_mid    = '#eae7e1',  -- strokeSubtle
  bg_mid2   = '#d2d1cd',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#3d4652',  -- ansi0
  fg_edge2  = '#3d4652',  -- ansi0
  fg_mid    = '#656c74',  -- contentSecondary
  fg_mid2   = '#84898e',  -- contentTertiary

  -- Accent
  accent    = '#12758a',  -- accent
  accent_bg = '#ebede7',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c25547',  -- ansi1
  red_bg    = '#f7ece3',  -- dangerContainer
  orange    = '#b86d3a',  -- red+yellow
  orange_bg = '#f3eae4',  -- container ladder
  yellow    = '#ac8125',  -- ansi3
  yellow_bg = '#f2ebdf',  -- warningContainer
  green     = '#57904d',  -- ansi2
  green_bg  = '#ebebdf',  -- successContainer
  cyan      = '#2f8fa6',  -- ansi6
  cyan_bg   = '#e3eef2',  -- container ladder
  azure     = '#3a74ad',  -- ansi4
  azure_bg  = '#ecece9',  -- infoContainer
  blue      = '#6e68a4',  -- azure+purple
  blue_bg   = '#ebebf4',  -- container ladder
  purple    = '#91589a',  -- ansi5
  purple_bg = '#f0e9f1',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#fbf8f2'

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

vim.g.colors_name = 'coastal-linen'
