-- Rex "Orchard Breeze" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f4f9ef',  -- source.background
  fg        = '#3a4a35',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f7fbf3',  -- surface
  bg_edge2  = '#f8fbf5',  -- surfaceRaised
  bg_mid    = '#e4eadf',  -- strokeSubtle
  bg_mid2   = '#ccd4c7',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#3a4a35',  -- ansi0
  fg_edge2  = '#3a4a35',  -- ansi0
  fg_mid    = '#62705d',  -- contentSecondary
  fg_mid2   = '#808d7b',  -- contentTertiary

  -- Accent
  accent    = '#3b792e',  -- accent
  accent_bg = '#e7f0e1',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c65043',  -- ansi1
  red_bg    = '#f1ebe0',  -- dangerContainer
  orange    = '#b96c35',  -- red+yellow
  orange_bg = '#f7e9e1',  -- container ladder
  yellow    = '#a8831f',  -- ansi3
  yellow_bg = '#ebeddd',  -- warningContainer
  green     = '#4f9440',  -- ansi2
  green_bg  = '#e7f0e1',  -- successContainer
  cyan      = '#37897a',  -- ansi6
  cyan_bg   = '#e0f0ec',  -- container ladder
  azure     = '#4478b0',  -- ansi4
  azure_bg  = '#e7efea',  -- infoContainer
  blue      = '#7269a6',  -- azure+purple
  blue_bg   = '#ebeaf8',  -- container ladder
  purple    = '#90569c',  -- ansi5
  purple_bg = '#f2e8f4',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#f7fbf3'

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

vim.g.colors_name = 'orchard-breeze'
