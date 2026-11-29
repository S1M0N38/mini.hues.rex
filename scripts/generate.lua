-- Generate the `mini.hues` color scheme pack from Rex's SuperUI design tokens.
--
--   nvim -l scripts/generate.lua
--
-- Writes:
--   themes.json            frozen snapshot of the Rex tokens used
--   colors/<theme id>.lua  one color scheme per Rex theme
--
-- `scripts/verify.lua` re-derives everything from the snapshot and diffs it
-- against the committed files, so this script only needs to run when Rex
-- itself changes.

local script_dir = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:gsub('^@', ''), ':h')
package.path = script_dir .. '/?.lua;' .. package.path

-- `mini.colors` (used for Oklch math) comes from the vendored mini.nvim clone.
vim.opt.rtp:prepend(vim.fn.fnamemodify(script_dir, ':h') .. '/repos/mini.nvim')

local lib = require('lib')

local schemes_per_appearance = { dark = 0, light = 0 }
local problems = {}

-- Emit one color scheme file ---------------------------------------------------

local HEADINGS = {
  { title = 'Base colors', keys = { 'bg', 'fg' } },
  { title = 'Background ladder (second one is the stronger step away from `bg`)', keys = { 'bg_edge', 'bg_edge2', 'bg_mid', 'bg_mid2' } },
  { title = 'Foreground ladder (second one is the stronger step away from `bg`)', keys = { 'fg_edge', 'fg_edge2', 'fg_mid', 'fg_mid2' } },
  { title = 'Accent', keys = { 'accent', 'accent_bg' } },
  {
    title = 'Color circle (text color above, matching background fill below)',
    keys = {
      'red', 'red_bg', 'orange', 'orange_bg', 'yellow', 'yellow_bg', 'green', 'green_bg',
      'cyan', 'cyan_bg', 'azure', 'azure_bg', 'blue', 'blue_bg', 'purple', 'purple_bg',
    },
  },
}

local function render_scheme(entry, palette, origin)
  local name = lib.scheme_name(entry.id)
  local out = {}

  local function add(line) out[#out + 1] = line end

  add(('-- Rex "%s" (%s) for mini.hues'):format(entry.name, entry.appearance))
  add('-- Transparent: the pane surface Rex draws shows through.')
  add('')
  add(("if vim.o.background ~= '%s' then vim.o.background = '%s' end"):format(entry.appearance, entry.appearance))
  add('')
  add('local palette = {')

  local rendered = {}
  for _, heading in ipairs(HEADINGS) do
    local lines = {}
    for _, key in ipairs(heading.keys) do
      local hex = palette[key]
      lines[#lines + 1] = ("  %-9s = %-11s -- %s"):format(key, ("'" .. hex .. "',"), origin[key])
    end
    if #lines > 0 then rendered[#rendered + 1] = '  -- ' .. heading.title .. '\n' .. table.concat(lines, '\n') end
  end
  add(table.concat(rendered, '\n\n'))
  add('}')
  add('')
  add("require('mini.hues').apply_palette(palette)")
  add('')

  -- Transparent background: Rex owns the pane surface (and dims unfocused
  -- panes), so leave Normal background-less like a TUI using the terminal
  -- default. mini.hues builds inverse text with `fg = bg`; retarget it to the
  -- pane colour, otherwise it would keep the canvas hex.
  add('-- Leave the background to the terminal: Rex paints the pane surface and dims')
  add('-- unfocused panes, like a TUI whose cells use the default background (pi).')
  add('-- Inverse text is built with `fg = bg`; point it at the pane instead.')
  add(("local pane = '%s'"):format(entry.tokens.terminalBg))
  add('')
  add('local function retarget(group)')
  add('  local hl = vim.api.nvim_get_hl(0, { name = group, link = false, create = false })')
  add('  if hl.fg == nil then return end')
  add('  hl.fg = pane')
  add('  vim.api.nvim_set_hl(0, group, hl)')
  add('end')
  add('')
  add("vim.api.nvim_set_hl(0, 'Normal', { fg = palette.fg, bg = 'NONE' })")
  add("vim.api.nvim_set_hl(0, 'NormalNC', { link = 'Normal' })")
  add('')
  add('for _, group in ipairs({')
  local line = ' '
  for _, group in ipairs(lib.inverse_groups()) do
    local piece = (" '%s',"):format(group)
    if #line + #piece > 78 then add(line); line = ' ' end
    line = line .. piece
  end
  add(line)
  add('}) do retarget(group) end')
  add('')
  add(("vim.g.colors_name = '%s'"):format(name))
  add('')

  return table.concat(out, '\n')
end

-- Main ------------------------------------------------------------------------

io.write('reading ' .. lib.rex_themes_path .. '\n')
local entries = lib.read_rex_themes()
io.write(('reduced %d themes\n\n'):format(#entries))

local palettes = {}
for _, entry in ipairs(entries) do
  local palette, origin = lib.build_palette(entry)
  palettes[entry.id] = { entry = entry, palette = palette, origin = origin }

  local schedule = lib.check_palette(entry, palette)
  for _, p in ipairs(schedule) do problems[#problems + 1] = p end

  local path = lib.scheme_path(entry.id)
  lib.write_file(path, render_scheme(entry, palette, origin))
  schemes_per_appearance[entry.appearance] = schemes_per_appearance[entry.appearance] + 1
  io.write(('  %-34s %-5s -> colors/%s.lua\n'):format(entry.id, entry.appearance, lib.scheme_name(entry.id)))
end

-- Frozen snapshot of the inputs, so the pack can be rebuilt/verified without
-- Rex installed and so token drift is visible in diffs.
local source_content = lib.read_file(lib.rex_themes_path)
lib.write_snapshot(entries, {
  source_path = lib.rex_themes_path,
  source_sha256 = vim.fn.sha256(source_content),
  theme_count = #entries,
})

io.write(('\nwrote themes.json and %d color schemes (%d dark, %d light)\n'):format(
  #entries, schemes_per_appearance.dark, schemes_per_appearance.light))

if #problems > 0 then
  io.write(('\n%d consistency problem(s):\n'):format(#problems))
  for _, p in ipairs(problems) do io.write('  ' .. p .. '\n') end
  os.exit(1)
end
io.write('\nall palettes pass consistency checks\n')
