-- Rex "Charcoal Atelier" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#161616',  -- source.background
  fg        = '#d6d2cc',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1a1a1a',  -- surface
  bg_edge2  = '#262626',  -- surfaceRaised
  bg_mid    = '#373635',  -- strokeSubtle
  bg_mid2   = '#4b4a48',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#efece7',  -- tt-15
  fg_edge2  = '#efece7',  -- tt-15
  fg_mid    = '#8f8c88',  -- contentSecondary
  fg_mid2   = '#716f6c',  -- contentTertiary

  -- Accent
  accent    = '#e66543',  -- accent
  accent_bg = '#33231e',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#d96a4d',  -- ansi1
  red_bg    = '#32231f',  -- dangerContainer
  orange    = '#d68d63',  -- red+yellow
  orange_bg = '#2f2722',  -- container ladder
  yellow    = '#cfae7a',  -- ansi3
  yellow_bg = '#2f2b25',  -- warningContainer
  green     = '#9aab84',  -- ansi2
  green_bg  = '#282a26',  -- successContainer
  cyan      = '#8fafa8',  -- ansi6
  cyan_bg   = '#212b29',  -- container ladder
  azure     = '#8aa0b4',  -- ansi4
  azure_bg  = '#26292c',  -- infoContainer
  blue      = '#9f9aae',  -- azure+purple
  blue_bg   = '#292730',  -- container ladder
  purple    = '#b193a8',  -- ansi5
  purple_bg = '#2e262c',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#1a1a1a'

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

vim.g.colors_name = 'charcoal-atelier'
