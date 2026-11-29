-- Rex "Phosphor Archive" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0a120c',  -- source.background
  fg        = '#a8e5a8',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0f1610',  -- surface
  bg_edge2  = '#1a221c',  -- surfaceRaised
  bg_mid    = '#243526',  -- strokeSubtle
  bg_mid2   = '#344a36',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#d2f5d2',  -- tt-15
  fg_edge2  = '#d2f5d2',  -- tt-15
  fg_mid    = '#689069',  -- contentSecondary
  fg_mid2   = '#527253',  -- contentTertiary

  -- Accent
  accent    = '#58f158',  -- accent
  accent_bg = '#172f18',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf9a5f',  -- ansi1
  red_bg    = '#252518',  -- dangerContainer
  orange    = '#bfbc60',  -- red+yellow
  orange_bg = '#28270f',  -- container ladder
  yellow    = '#a5dc5f',  -- ansi3
  yellow_bg = '#1e2d19',  -- warningContainer
  green     = '#4fd24f',  -- ansi2
  green_bg  = '#152c17',  -- successContainer
  cyan      = '#5fdcb0',  -- ansi6
  cyan_bg   = '#102c22',  -- container ladder
  azure     = '#55b884',  -- ansi4
  azure_bg  = '#15281c',  -- infoContainer
  blue      = '#74c37d',  -- azure+purple
  blue_bg   = '#192b1a',  -- container ladder
  purple    = '#8fce74',  -- ansi5
  purple_bg = '#1d2a17',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#0f1610'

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

vim.g.colors_name = 'phosphor-archive'
