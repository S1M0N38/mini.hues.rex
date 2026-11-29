-- Rex "Alpine Milk" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#fafafa',  -- source.background
  fg        = '#333940',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fafbfd',  -- surface
  bg_edge2  = '#fbfcfe',  -- surfaceRaised
  bg_mid    = '#eaebeb',  -- strokeSubtle
  bg_mid2   = '#d3d4d6',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#333940',  -- ansi0
  fg_edge2  = '#333940',  -- ansi0
  fg_mid    = '#696e74',  -- contentSecondary
  fg_mid2   = '#878b90',  -- contentTertiary

  -- Accent
  accent    = '#2d6fb1',  -- accent
  accent_bg = '#e9eff5',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c94f46',  -- ansi1
  red_bg    = '#f7edec',  -- dangerContainer
  orange    = '#bf6c38',  -- red+yellow
  orange_bg = '#f5eeea',  -- container ladder
  yellow    = '#b28422',  -- ansi3
  yellow_bg = '#f3f1ec',  -- warningContainer
  green     = '#4a9256',  -- ansi2
  green_bg  = '#eaefea',  -- successContainer
  cyan      = '#2e8fa0',  -- ansi6
  cyan_bg   = '#e9f1f3',  -- container ladder
  azure     = '#3d7cc9',  -- ansi4
  azure_bg  = '#ecf0f6',  -- infoContainer
  blue      = '#6c6fbc',  -- azure+purple
  blue_bg   = '#eeeff5',  -- container ladder
  purple    = '#8a5fb0',  -- ansi5
  purple_bg = '#f1eef4',  -- container ladder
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

vim.g.colors_name = 'alpine-milk'
