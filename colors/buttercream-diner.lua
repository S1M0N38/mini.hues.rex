-- Rex "Buttercream Diner" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#fbf3dd',  -- source.background
  fg        = '#4d3f33',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fcf6e6',  -- surface
  bg_edge2  = '#fdf8eb',  -- surfaceRaised
  bg_mid    = '#ece4ce',  -- strokeSubtle
  bg_mid2   = '#d7cdb9',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#4d3f33',  -- ansi0
  fg_edge2  = '#4d3f33',  -- ansi0
  fg_mid    = '#756759',  -- contentSecondary
  fg_mid2   = '#918474',  -- contentTertiary

  -- Accent
  accent    = '#b04827',  -- accent
  accent_bg = '#f7e7d0',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c8432f',  -- ansi1
  red_bg    = '#f8e7d0',  -- dangerContainer
  orange    = '#bc6325',  -- red+yellow
  orange_bg = '#fce4d7',  -- container ladder
  yellow    = '#ac7c14',  -- ansi3
  yellow_bg = '#f4ead1',  -- warningContainer
  green     = '#5c8a3c',  -- ansi2
  green_bg  = '#f0ebd2',  -- successContainer
  cyan      = '#38857a',  -- ansi6
  cyan_bg   = '#d3f1ec',  -- container ladder
  azure     = '#3f74a8',  -- ansi4
  azure_bg  = '#ede9d9',  -- infoContainer
  blue      = '#7a679a',  -- azure+purple
  blue_bg   = '#ede5fd',  -- container ladder
  purple    = '#a2538c',  -- ansi5
  purple_bg = '#f9e2f1',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#fcf6e6'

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

vim.g.colors_name = 'buttercream-diner'
