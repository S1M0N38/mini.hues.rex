-- Rex "Neon Arcade" (dark) for mini.hues

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0d0d15',  -- source.background
  fg        = '#d8dcf0',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#111118',  -- surface
  bg_edge2  = '#1d1d25',  -- surfaceRaised
  bg_mid    = '#2d2e39',  -- strokeSubtle
  bg_mid2   = '#41424e',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#f0f2ff',  -- tt-15
  fg_edge2  = '#f0f2ff',  -- tt-15
  fg_mid    = '#818393',  -- contentSecondary
  fg_mid2   = '#656775',  -- contentTertiary

  -- Accent
  accent    = '#ff4fd8',  -- accent
  accent_bg = '#2e192f',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#ff5370',  -- ansi1
  red_bg    = '#2e1a23',  -- dangerContainer
  orange    = '#ff986e',  -- red+yellow
  orange_bg = '#301f17',  -- container ladder
  yellow    = '#ffd166',  -- ansi3
  yellow_bg = '#2c2724',  -- warningContainer
  green     = '#3ddc97',  -- ansi2
  green_bg  = '#192928',  -- successContainer
  cyan      = '#2fd6e0',  -- ansi6
  cyan_bg   = '#0f282a',  -- container ladder
  azure     = '#4f9cff',  -- ansi4
  azure_bg  = '#182034',  -- infoContainer
  blue      = '#978bff',  -- azure+purple
  blue_bg   = '#222132',  -- container ladder
  purple    = '#c774ff',  -- ansi5
  purple_bg = '#281f2f',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'neon-arcade'
