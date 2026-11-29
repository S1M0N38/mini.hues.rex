-- Rex "Lavender Postcard" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f7f4fb',  -- source.background
  fg        = '#40374f',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f9f7fc',  -- surface
  bg_edge2  = '#faf8fd',  -- surfaceRaised
  bg_mid    = '#e8e5ed',  -- strokeSubtle
  bg_mid2   = '#d2ced9',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#40374f',  -- ansi0
  fg_edge2  = '#40374f',  -- ansi0
  fg_mid    = '#6f677c',  -- contentSecondary
  fg_mid2   = '#8b8597',  -- contentTertiary

  -- Accent
  accent    = '#7758bb',  -- accent
  accent_bg = '#ede9f7',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c04e56',  -- ansi1
  red_bg    = '#f4e8ee',  -- dangerContainer
  orange    = '#b46844',  -- red+yellow
  orange_bg = '#f2e8e4',  -- container ladder
  yellow    = '#a67e28',  -- ansi3
  yellow_bg = '#eee8e9',  -- warningContainer
  green     = '#4a8f56',  -- ansi2
  green_bg  = '#e9ebed',  -- successContainer
  cyan      = '#3e8496',  -- ansi6
  cyan_bg   = '#e2edf0',  -- container ladder
  azure     = '#4a6fc0',  -- ansi4
  azure_bg  = '#e8e9f6',  -- infoContainer
  blue      = '#6c64bc',  -- azure+purple
  blue_bg   = '#eaeaf3',  -- container ladder
  purple    = '#8557b8',  -- ansi5
  purple_bg = '#ece9f2',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#f9f7fc'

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

vim.g.colors_name = 'lavender-postcard'
