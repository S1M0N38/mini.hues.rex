-- Rex "Sonoran Dusk" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#171412',  -- source.background
  fg        = '#ddd0bf',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1b1816',  -- surface
  bg_edge2  = '#272422',  -- surfaceRaised
  bg_mid    = '#393430',  -- strokeSubtle
  bg_mid2   = '#4e4842',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f2e9dc',  -- tt-15
  fg_edge2  = '#f2e9dc',  -- tt-15
  fg_mid    = '#938a7e',  -- contentSecondary
  fg_mid2   = '#746d64',  -- contentTertiary

  -- Accent
  accent    = '#e8a860',  -- accent
  accent_bg = '#33281e',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#d96e56',  -- ansi1
  red_bg    = '#32211c',  -- dangerContainer
  orange    = '#dd8a59',  -- red+yellow
  orange_bg = '#302620',  -- container ladder
  yellow    = '#e0a45c',  -- ansi3
  yellow_bg = '#32281e',  -- warningContainer
  green     = '#a0b06a',  -- ansi2
  green_bg  = '#2a291f',  -- successContainer
  cyan      = '#92b39c',  -- ansi6
  cyan_bg   = '#212b24',  -- container ladder
  azure     = '#8598b0',  -- ansi4
  azure_bg  = '#272628',  -- infoContainer
  blue      = '#a392a9',  -- azure+purple
  blue_bg   = '#2c252f',  -- container ladder
  purple    = '#bd8aa2',  -- ansi5
  purple_bg = '#30242a',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#1b1816'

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

vim.g.colors_name = 'sonoran-dusk'
