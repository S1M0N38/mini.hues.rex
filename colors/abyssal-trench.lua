-- Rex "Abyssal Trench" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#06101a',  -- source.background
  fg        = '#b8cdd9',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#0a141d',  -- surface
  bg_edge2  = '#16202a',  -- surfaceRaised
  bg_mid    = '#25323d',  -- strokeSubtle
  bg_mid2   = '#384652',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#dcebf3',  -- tt-15
  fg_edge2  = '#dcebf3',  -- tt-15
  fg_mid    = '#768894',  -- contentSecondary
  fg_mid2   = '#5b6b77',  -- contentTertiary

  -- Accent
  accent    = '#4fe3c1',  -- accent
  accent_bg = '#102c31',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e26a6a',  -- ansi1
  red_bg    = '#251f27',  -- dangerContainer
  orange    = '#dd9065',  -- red+yellow
  orange_bg = '#2f2018',  -- container ladder
  yellow    = '#d4b25e',  -- ansi3
  yellow_bg = '#212727',  -- warningContainer
  green     = '#52c79a',  -- ansi2
  green_bg  = '#10292d',  -- successContainer
  cyan      = '#3fbdc9',  -- ansi6
  cyan_bg   = '#14282a',  -- container ladder
  azure     = '#4a90c9',  -- ansi4
  azure_bg  = '#0f2232',  -- infoContainer
  blue      = '#7485c9',  -- azure+purple
  blue_bg   = '#1f2331',  -- container ladder
  purple    = '#9179c9',  -- ansi5
  purple_bg = '#25212f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#0a141d'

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

vim.g.colors_name = 'abyssal-trench'
