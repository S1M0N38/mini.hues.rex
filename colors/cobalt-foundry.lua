-- Rex "Cobalt Foundry" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#10151c',  -- source.background
  fg        = '#c2cedb',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#141920',  -- surface
  bg_edge2  = '#20252c',  -- surfaceRaised
  bg_mid    = '#2f363e',  -- strokeSubtle
  bg_mid2   = '#424a53',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e2eaf2',  -- tt-15
  fg_edge2  = '#e2eaf2',  -- tt-15
  fg_mid    = '#828c97',  -- contentSecondary
  fg_mid2   = '#666f79',  -- contentTertiary

  -- Accent
  accent    = '#4fa8ff',  -- accent
  accent_bg = '#1a293b',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e57373',  -- ansi1
  red_bg    = '#2e2429',  -- dangerContainer
  orange    = '#de8f6a',  -- red+yellow
  orange_bg = '#32251f',  -- container ladder
  yellow    = '#d4a95f',  -- ansi3
  yellow_bg = '#2a2a28',  -- warningContainer
  green     = '#81b366',  -- ansi2
  green_bg  = '#1f2b28',  -- successContainer
  cyan      = '#56b3c4',  -- ansi6
  cyan_bg   = '#1b2b2e',  -- container ladder
  azure     = '#4f95e0',  -- ansi4
  azure_bg  = '#1a2737',  -- infoContainer
  blue      = '#7c8ed8',  -- azure+purple
  blue_bg   = '#242733',  -- container ladder
  purple    = '#9d85cf',  -- ansi5
  purple_bg = '#292632',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#141920'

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

vim.g.colors_name = 'cobalt-foundry'
