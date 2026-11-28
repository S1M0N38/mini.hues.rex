-- Rex "Moss Cathedral" (dark) for mini.hues

if vim.o.background ~= 'dark' then vim.o.background = 'dark' end

local palette = {
  -- Base colors
  bg        = '#0f1710',  -- source.background
  fg        = '#c6d5c2',  -- source.foreground

  -- Background ladder (second one is the stronger step away from `bg`)
  bg_edge   = '#141b14',  -- surface
  bg_edge2  = '#1f2720',  -- surfaceRaised
  bg_mid    = '#2e382e',  -- strokeSubtle
  bg_mid2   = '#424c41',  -- stroke

  -- Foreground ladder (second one is the stronger step away from `bg`)
  fg_edge   = '#e4eee1',  -- tt-15
  fg_edge2  = '#e4eee1',  -- tt-15
  fg_mid    = '#828f80',  -- contentSecondary
  fg_mid2   = '#667164',  -- contentTertiary

  -- Accent
  accent    = '#8fd48f',  -- accent
  accent_bg = '#213021',  -- accentContainer

  -- Color circle (text color above, matching background fill below)
  red       = '#d4756b',  -- ansi1
  red_bg    = '#2b251d',  -- dangerContainer
  orange    = '#d29566',  -- red+yellow
  orange_bg = '#33261b',  -- container ladder
  yellow    = '#cdb35e',  -- ansi3
  yellow_bg = '#292d1c',  -- warningContainer
  green     = '#74bd74',  -- ansi2
  green_bg  = '#1d2e1e',  -- successContainer
  cyan      = '#6bb8a0',  -- ansi6
  cyan_bg   = '#1a2d27',  -- container ladder
  azure     = '#6d9cba',  -- ansi4
  azure_bg  = '#1c2a27',  -- infoContainer
  blue      = '#8b93bc',  -- azure+purple
  blue_bg   = '#252836',  -- container ladder
  purple    = '#a488bd',  -- ansi5
  purple_bg = '#2d2533',  -- container ladder
}

require('mini.hues').apply_palette(palette)

vim.g.colors_name = 'moss-cathedral'
