-- Rex "Polar Aurora" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0b1016',  -- source.background
  fg        = '#cfdae2',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0f1419',  -- surface
  bg_edge2  = '#1b2026',  -- surfaceRaised
  bg_mid    = '#2b3138',  -- strokeSubtle
  bg_mid2   = '#3e454d',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e8f1f7',  -- tt-15
  fg_edge2  = '#e8f1f7',  -- tt-15
  fg_mid    = '#7e878f',  -- contentSecondary
  fg_mid2   = '#626a72',  -- contentTertiary

  -- Accent
  accent    = '#6ef2b8',  -- accent
  accent_bg = '#1a2e2d',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ee7189',  -- ansi1
  red_bg    = '#2a1f26',  -- dangerContainer
  orange    = '#ec9d7c',  -- red+yellow
  orange_bg = '#30231d',  -- container ladder
  yellow    = '#e5c568',  -- ansi3
  yellow_bg = '#272924',  -- warningContainer
  green     = '#55dfa2',  -- ansi2
  green_bg  = '#172c2a',  -- successContainer
  cyan      = '#47d3d6',  -- ansi6
  cyan_bg   = '#182a2a',  -- container ladder
  azure     = '#5fa5e8',  -- ansi4
  azure_bg  = '#172432',  -- infoContainer
  blue      = '#8997ec',  -- azure+purple
  blue_bg   = '#232532',  -- container ladder
  purple    = '#a888ef',  -- ansi5
  purple_bg = '#272430',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#0f1419'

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

vim.g.colors_name = 'polar-aurora'
