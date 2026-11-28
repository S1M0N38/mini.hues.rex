-- Rex "Oxblood Library" (dark) for mini.hues

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#191012',  -- source.background
  fg        = '#dfcbc2',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#1d1416',  -- surface
  bg_edge2  = '#292022',  -- surfaceRaised
  bg_mid    = '#3c3031',  -- strokeSubtle
  bg_mid2   = '#514443',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f1e4dd',  -- tt-15
  fg_edge2  = '#f1e4dd',  -- tt-15
  fg_mid    = '#968581',  -- contentSecondary
  fg_mid2   = '#776966',  -- contentTertiary

  -- Accent
  accent    = '#da655a',  -- accent
  accent_bg = '#331d1d',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf5a52',  -- ansi1
  red_bg    = '#331d1d',  -- dangerContainer
  orange    = '#d58157',  -- red+yellow
  orange_bg = '#30221b',  -- container ladder
  yellow    = '#d8a55c',  -- ansi3
  yellow_bg = '#33241e',  -- warningContainer
  green     = '#94ad72',  -- ansi2
  green_bg  = '#2b2520',  -- successContainer
  cyan      = '#8fb0a0',  -- ansi6
  cyan_bg   = '#1a2922',  -- container ladder
  azure     = '#8f97b8',  -- ansi4
  azure_bg  = '#2a2328',  -- infoContainer
  blue      = '#aa8ba6',  -- azure+purple
  blue_bg   = '#2d212b',  -- container ladder
  purple    = '#c07e93',  -- ansi5
  purple_bg = '#302125',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'oxblood-library'
