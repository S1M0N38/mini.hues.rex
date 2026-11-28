-- Rex "Merino Light" (light) for mini.hues

if vim.o.background ~= 'light' then vim.o.background = 'light' end

local palette = {
  -- Base colors
  bg        = '#ffffff',  -- source.background
  fg        = '#1f2328',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#fafbfc',  -- surfaceRaised
  bg_edge2  = '#f8f9fb',  -- surface
  bg_mid    = '#e7e9eb',  -- strokeSubtle
  bg_mid2   = '#d1d2d5',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#1f2328',  -- content
  fg_edge2  = '#1f2328',  -- content
  fg_mid    = '#696d71',  -- contentSecondary
  fg_mid2   = '#878a8e',  -- contentTertiary

  -- Accent
  accent    = '#0667d8',  -- accent
  accent_bg = '#e6effc',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#cf222e',  -- ansi1
  red_bg    = '#fee9e7',  -- dangerContainer
  orange    = '#b7481e',  -- red+yellow
  orange_bg = '#f9eae5',  -- container ladder
  yellow    = '#9d5c00',  -- ansi3
  yellow_bg = '#f5ede5',  -- warningContainer
  green     = '#116329',  -- ansi2
  green_bg  = '#e5ede6',  -- successContainer
  cyan      = '#1b7c83',  -- ansi6
  cyan_bg   = '#e1f1f3',  -- container ladder
  azure     = '#0969da',  -- ansi4
  azure_bg  = '#e6effc',  -- infoContainer
  blue      = '#5b5fdd',  -- azure+purple
  blue_bg   = '#eaedfa',  -- container ladder
  purple    = '#8250df',  -- ansi5
  purple_bg = '#eeebf9',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'merino-light'
