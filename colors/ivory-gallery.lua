-- Rex "Ivory Gallery" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#ffffff',  -- source.background
  fg        = '#1f2328',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fbfcfe',  -- surfaceRaised
  bg_edge2  = '#fafbfd',  -- surface
  bg_mid    = '#efeff0',  -- strokeSubtle
  bg_mid2   = '#d8d9da',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#1f2328',  -- ansi0
  fg_edge2  = '#1f2328',  -- ansi0
  fg_mid    = '#6e7175',  -- contentSecondary
  fg_mid2   = '#8c8e91',  -- contentTertiary

  -- Accent
  accent    = '#1a6fd4',  -- accent
  accent_bg = '#f2f7fd',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c13a24',  -- ansi1
  red_bg    = '#fbeae6',  -- dangerContainer
  orange    = '#af5618',  -- red+yellow
  orange_bg = '#faf1ed',  -- container ladder
  yellow    = '#9a6a00',  -- ansi3
  yellow_bg = '#f8f4ef',  -- warningContainer
  green     = '#2f7d3c',  -- ansi2
  green_bg  = '#ecf3ed',  -- successContainer
  cyan      = '#1b7c8c',  -- ansi6
  cyan_bg   = '#ebf6f8',  -- container ladder
  azure     = '#1a6fd4',  -- ansi4
  azure_bg  = '#f2f7fd',  -- infoContainer
  blue      = '#5d5fc4',  -- azure+purple
  blue_bg   = '#f1f3fb',  -- container ladder
  purple    = '#7d4bb5',  -- ansi5
  purple_bg = '#f5f2fa',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#fafbfd'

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

vim.g.colors_name = 'ivory-gallery'
