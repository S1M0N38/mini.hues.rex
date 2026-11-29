-- Rex "Peach Veranda" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#fdf3ec',  -- source.background
  fg        = '#4d3a33',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fef6f1',  -- surface
  bg_edge2  = '#fef8f4',  -- surfaceRaised
  bg_mid    = '#efe4dc',  -- strokeSubtle
  bg_mid2   = '#d9cdc6',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#4d3a33',  -- ansi0
  fg_edge2  = '#4d3a33',  -- ansi0
  fg_mid    = '#796760',  -- contentSecondary
  fg_mid2   = '#94847d',  -- contentTertiary

  -- Accent
  accent    = '#a95028',  -- accent
  accent_bg = '#f8e7de',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#c44f36',  -- ansi1
  red_bg    = '#f9e5dc',  -- dangerContainer
  orange    = '#b9682c',  -- red+yellow
  orange_bg = '#f5e8df',  -- container ladder
  yellow    = '#ab7c1c',  -- ansi3
  yellow_bg = '#f4e7db',  -- warningContainer
  green     = '#578c42',  -- ansi2
  green_bg  = '#f1ebe0',  -- successContainer
  cyan      = '#3a8878',  -- ansi6
  cyan_bg   = '#deefea',  -- container ladder
  azure     = '#4472ac',  -- ansi4
  azure_bg  = '#efe9e7',  -- infoContainer
  blue      = '#78669b',  -- azure+purple
  blue_bg   = '#ece8f5',  -- container ladder
  purple    = '#9c5589',  -- ansi5
  purple_bg = '#f3e6ef',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#fef6f1'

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

vim.g.colors_name = 'peach-veranda'
