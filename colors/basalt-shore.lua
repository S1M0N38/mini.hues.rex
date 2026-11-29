-- Rex "Basalt Shore" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#14181a',  -- source.background
  fg        = '#c8d3d3',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#181c1e',  -- surface
  bg_edge2  = '#25282a',  -- surfaceRaised
  bg_mid    = '#33383a',  -- strokeSubtle
  bg_mid2   = '#464c4e',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e5eded',  -- tt-15
  fg_edge2  = '#e5eded',  -- tt-15
  fg_mid    = '#879090',  -- contentSecondary
  fg_mid2   = '#6a7273',  -- contentTertiary

  -- Accent
  accent    = '#7fd8c4',  -- accent
  accent_bg = '#243231',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#dd7a72',  -- ansi1
  red_bg    = '#302727',  -- dangerContainer
  orange    = '#d99672',  -- red+yellow
  orange_bg = '#322a25',  -- container ladder
  yellow    = '#d2b071',  -- ansi3
  yellow_bg = '#2e2d28',  -- warningContainer
  green     = '#7cbfa0',  -- ansi2
  green_bg  = '#232f2d',  -- successContainer
  cyan      = '#66c2b5',  -- ansi6
  cyan_bg   = '#242e2c',  -- container ladder
  azure     = '#729fc0',  -- ansi4
  azure_bg  = '#212b31',  -- infoContainer
  blue      = '#8e97c0',  -- azure+purple
  blue_bg   = '#292b34',  -- container ladder
  purple    = '#a68fc0',  -- ansi5
  purple_bg = '#2e2a32',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#181c1e'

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

vim.g.colors_name = 'basalt-shore'
