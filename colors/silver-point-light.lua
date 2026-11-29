-- Rex "Silver Point Light" (light) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#f4f4f4',  -- source.background
  fg        = '#1a1a1a',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#f5f7f9',  -- surface
  bg_edge2  = '#f7f9fa',  -- surfaceRaised
  bg_mid    = '#e5e5e5',  -- strokeSubtle
  bg_mid2   = '#cfcfcf',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#1a1a1a',  -- ansi0
  fg_edge2  = '#1a1a1a',  -- ansi0
  fg_mid    = '#6a6a6a',  -- contentSecondary
  fg_mid2   = '#878787',  -- contentTertiary

  -- Accent
  accent    = '#696969',  -- accent
  accent_bg = '#e8e8e8',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#5c5c5c',  -- ansi1
  red_bg    = '#e2e2e2',  -- dangerContainer
  orange    = '#5c5c5c',  -- red+yellow
  orange_bg = '#e7e7e7',  -- container ladder
  yellow    = '#5c5c5c',  -- ansi3
  yellow_bg = '#e2e2e2',  -- warningContainer
  green     = '#8e8e8e',  -- ansi2
  green_bg  = '#ebebeb',  -- successContainer
  cyan      = '#8e8e8e',  -- ansi6
  cyan_bg   = '#e7e7e7',  -- container ladder
  azure     = '#8e8e8e',  -- ansi4
  azure_bg  = '#ebebeb',  -- infoContainer
  blue      = '#757575',  -- azure+purple
  blue_bg   = '#e7e7e7',  -- container ladder
  purple    = '#5c5c5c',  -- ansi5
  purple_bg = '#e7e7e7',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#f5f7f9'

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

vim.g.colors_name = 'silver-point-light'
