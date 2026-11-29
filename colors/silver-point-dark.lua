-- Rex "Silver Point Dark" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#131313',  -- source.background
  fg        = '#b4b4b4',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#171717',  -- surface
  bg_edge2  = '#232323',  -- surfaceRaised
  bg_mid    = '#333333',  -- strokeSubtle
  bg_mid2   = '#474747',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f4f4f4',  -- tt-15
  fg_edge2  = '#f4f4f4',  -- tt-15
  fg_mid    = '#898989',  -- contentSecondary
  fg_mid2   = '#6c6c6c',  -- contentTertiary

  -- Accent
  accent    = '#898989',  -- accent
  accent_bg = '#222222',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#b4b4b4',  -- ansi1
  red_bg    = '#292929',  -- dangerContainer
  orange    = '#b4b4b4',  -- red+yellow
  orange_bg = '#252525',  -- container ladder
  yellow    = '#b4b4b4',  -- ansi3
  yellow_bg = '#292929',  -- warningContainer
  green     = '#707070',  -- ansi2
  green_bg  = '#222222',  -- successContainer
  cyan      = '#707070',  -- ansi6
  cyan_bg   = '#252525',  -- container ladder
  azure     = '#707070',  -- ansi4
  azure_bg  = '#222222',  -- infoContainer
  blue      = '#919191',  -- azure+purple
  blue_bg   = '#252525',  -- container ladder
  purple    = '#b4b4b4',  -- ansi5
  purple_bg = '#252525',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#171717'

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

vim.g.colors_name = 'silver-point-dark'
