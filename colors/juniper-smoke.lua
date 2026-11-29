-- Rex "Juniper Smoke" (dark) for mini.hues
-- Transparent: the pane surface Rex draws shows through.

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#171b18',  -- source.background
  fg        = '#ccd5cd',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1b1f1c',  -- surface
  bg_edge2  = '#282c29',  -- surfaceRaised
  bg_mid    = '#363b37',  -- strokeSubtle
  bg_mid2   = '#4a4f4b',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e8ede8',  -- tt-15
  fg_edge2  = '#e8ede8',  -- tt-15
  fg_mid    = '#8b938c',  -- contentSecondary
  fg_mid2   = '#6e756f',  -- contentTertiary

  -- Accent
  accent    = '#a9c7ad',  -- accent
  accent_bg = '#2b332d',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#d59090',  -- ansi1
  red_bg    = '#322c29',  -- dangerContainer
  orange    = '#d5a68e',  -- red+yellow
  orange_bg = '#352d29',  -- container ladder
  yellow    = '#d3bb8b',  -- ansi3
  yellow_bg = '#313128',  -- warningContainer
  green     = '#99bd9b',  -- ansi2
  green_bg  = '#29312a',  -- successContainer
  cyan      = '#92bab2',  -- ansi6
  cyan_bg   = '#28312f',  -- container ladder
  azure     = '#8ea8c0',  -- ansi4
  azure_bg  = '#282f2f',  -- infoContainer
  blue      = '#a2a2be',  -- azure+purple
  blue_bg   = '#2e2e36',  -- container ladder
  purple    = '#b39cbb',  -- ansi5
  purple_bg = '#322d33',  -- container ladder
}

require('mini.hues').apply_palette(palette)

-- Leave the background to the terminal: Rex paints the pane surface and dims
-- unfocused panes, like a TUI whose cells use the default background (pi).
-- Inverse text is built with `fg = bg`; point it at the pane instead.
local pane = '#1b1f1c'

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

vim.g.colors_name = 'juniper-smoke'
