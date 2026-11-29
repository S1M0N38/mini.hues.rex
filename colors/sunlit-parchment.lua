-- Rex "Sunlit Parchment" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f8f2e3',  -- source.background
  fg        = '#4a3f2e',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#faf5ea',  -- surface
  bg_edge2  = '#fbf7ee',  -- surfaceRaised
  bg_mid    = '#e9e3d3',  -- strokeSubtle
  bg_mid2   = '#d4cdbd',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#4a3f2e',  -- ansi0
  fg_edge2  = '#4a3f2e',  -- ansi0
  fg_mid    = '#726857',  -- contentSecondary
  fg_mid2   = '#8e8474',  -- contentTertiary

  -- Accent
  accent    = '#975a0f',  -- accent
  accent_bg = '#f1e7d5',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#b8442f',  -- ansi1
  red_bg    = '#f5e8d8',  -- dangerContainer
  orange    = '#aa5f24',  -- red+yellow
  orange_bg = '#f5e4d9',  -- container ladder
  yellow    = '#9a7410',  -- ansi3
  yellow_bg = '#eee6d2',  -- warningContainer
  green     = '#587f35',  -- ansi2
  green_bg  = '#e9e7d4',  -- successContainer
  cyan      = '#337a70',  -- ansi6
  cyan_bg   = '#d8ede9',  -- container ladder
  azure     = '#3a6ea5',  -- ansi4
  azure_bg  = '#eae8df',  -- infoContainer
  blue      = '#70649a',  -- azure+purple
  blue_bg   = '#e8e5f6',  -- container ladder
  purple    = '#96568e',  -- ansi5
  purple_bg = '#f2e2ef',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#faf5ea'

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

vim.g.colors_name = 'sunlit-parchment'
