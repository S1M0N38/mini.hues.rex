-- Rex "Porcelain Morning" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f7f9fa',  -- source.background
  fg        = '#2e3a42',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f8fbfc',  -- surface
  bg_edge2  = '#fafcfc',  -- surfaceRaised
  bg_mid    = '#e7eaeb',  -- strokeSubtle
  bg_mid2   = '#cfd4d6',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#2e3a42',  -- ansi0
  fg_edge2  = '#2e3a42',  -- ansi0
  fg_mid    = '#656e75',  -- contentSecondary
  fg_mid2   = '#838b91',  -- contentTertiary

  -- Accent
  accent    = '#176dbf',  -- accent
  accent_bg = '#e6eef6',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c74e42',  -- ansi1
  red_bg    = '#f4ecec',  -- dangerContainer
  orange    = '#bd6735',  -- red+yellow
  orange_bg = '#f4ece8',  -- container ladder
  yellow    = '#b07c22',  -- ansi3
  yellow_bg = '#f0eeea',  -- warningContainer
  green     = '#3d8a4e',  -- ansi2
  green_bg  = '#e9f0ec',  -- successContainer
  cyan      = '#22808a',  -- ansi6
  cyan_bg   = '#e7f0f1',  -- container ladder
  azure     = '#2c6fbe',  -- ansi4
  azure_bg  = '#e9eff6',  -- infoContainer
  blue      = '#6364b3',  -- azure+purple
  blue_bg   = '#ecedf5',  -- container ladder
  purple    = '#8455a8',  -- ansi5
  purple_bg = '#f0ecf3',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#f8fbfc'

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

vim.g.colors_name = 'porcelain-morning'
