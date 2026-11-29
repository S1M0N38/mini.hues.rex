-- Rex "Merino Dark" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0d1117',  -- source.background
  fg        = '#e6edf3',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0f1319',  -- surface
  bg_edge2  = '#1e2023',  -- surfaceRaised
  bg_mid    = '#2e3135',  -- strokeSubtle
  bg_mid2   = '#424549',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#ffffff',  -- tt-15
  fg_edge2  = '#ffffff',  -- tt-15
  fg_mid    = '#82878c',  -- contentSecondary
  fg_mid2   = '#666a6f',  -- contentTertiary

  -- Accent
  accent    = '#3485fa',  -- accent
  accent_bg = '#142134',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ff7b72',  -- ansi1
  red_bg    = '#2e2125',  -- dangerContainer
  orange    = '#e98c53',  -- red+yellow
  orange_bg = '#2e2018',  -- container ladder
  yellow    = '#d29922',  -- ansi3
  yellow_bg = '#27241f',  -- warningContainer
  green     = '#3fb950',  -- ansi2
  green_bg  = '#162822',  -- successContainer
  cyan      = '#39c5cf',  -- ansi6
  cyan_bg   = '#132829',  -- container ladder
  azure     = '#58a6ff',  -- ansi4
  azure_bg  = '#182536',  -- infoContainer
  blue      = '#939aff',  -- azure+purple
  blue_bg   = '#212231',  -- container ladder
  purple    = '#bc8cff',  -- ansi5
  purple_bg = '#26212f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#0d1117'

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

vim.g.colors_name = 'merino-dark'
