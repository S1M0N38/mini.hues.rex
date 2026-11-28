-- Rex "Ink Meridian" (dark) for mini.hues

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#101623',  -- source.background
  fg        = '#ccd6ea',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#151a26',  -- surface
  bg_edge2  = '#202734',  -- surfaceRaised
  bg_mid    = '#2f3645',  -- strokeSubtle
  bg_mid2   = '#434a5a',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e6ecf7',  -- tt-15
  fg_edge2  = '#e6ecf7',  -- tt-15
  fg_mid    = '#848d9f',  -- contentSecondary
  fg_mid2   = '#677081',  -- contentTertiary

  -- Accent
  accent    = '#83a8f2',  -- accent
  accent_bg = '#202a3f',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#de6e7c',  -- ansi1
  red_bg    = '#2e2431',  -- dangerContainer
  orange    = '#dd9076',  -- red+yellow
  orange_bg = '#36251f',  -- container ladder
  yellow    = '#d9b06e',  -- ansi3
  yellow_bg = '#2b2c30',  -- warningContainer
  green     = '#7cbf8e',  -- ansi2
  green_bg  = '#1f2d33',  -- successContainer
  cyan      = '#67b7cf',  -- ansi6
  cyan_bg   = '#192d34',  -- container ladder
  azure     = '#6f96e8',  -- ansi4
  azure_bg  = '#1d283e',  -- infoContainer
  blue      = '#8d8fe4',  -- azure+purple
  blue_bg   = '#272838',  -- container ladder
  purple    = '#a687e0',  -- ansi5
  purple_bg = '#2c2736',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'ink-meridian'
