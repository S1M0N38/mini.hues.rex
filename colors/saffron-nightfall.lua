-- Rex "Saffron Nightfall" (dark) for mini.hues

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#131320',  -- source.background
  fg        = '#d9d4c8',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#171723',  -- surface
  bg_edge2  = '#232330',  -- surfaceRaised
  bg_mid    = '#34343e',  -- strokeSubtle
  bg_mid2   = '#484850',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f1ecdf',  -- tt-15
  fg_edge2  = '#f1ecdf',  -- tt-15
  fg_mid    = '#8d8a89',  -- contentSecondary
  fg_mid2   = '#6f6d70',  -- contentTertiary

  -- Accent
  accent    = '#ffc247',  -- accent
  accent_bg = '#322c2c',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#e0705f',  -- ansi1
  red_bg    = '#2f212b',  -- dangerContainer
  orange    = '#f09a57',  -- red+yellow
  orange_bg = '#312821',  -- container ladder
  yellow    = '#ffc247',  -- ansi3
  yellow_bg = '#322c2c',  -- warningContainer
  green     = '#9cb56b',  -- ansi2
  green_bg  = '#252a2d',  -- successContainer
  cyan      = '#76b7ad',  -- ansi6
  cyan_bg   = '#202d2b',  -- container ladder
  azure     = '#7d8fd0',  -- ansi4
  azure_bg  = '#222438',  -- infoContainer
  blue      = '#9e8cc8',  -- azure+purple
  blue_bg   = '#2b2832',  -- container ladder
  purple    = '#bb87c0',  -- ansi5
  purple_bg = '#2e272f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'saffron-nightfall'
