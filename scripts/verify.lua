-- Verify the generated color scheme pack against the frozen Rex token snapshot.
--
--   nvim -l scripts/verify.lua                 # full check + report
--   nvim -l scripts/verify.lua --source        # also re-read Rex.app and diff
--   nvim -l scripts/verify.lua --dump <id>     # print one theme's provenance
--
-- What it does:
--   1. Re-derives every palette from `themes.json`.
--   2. Loads each `colors/*.lua` in a sandbox (stubbed `vim` + `require`)
--      and captures the table actually handed to `mini.hues.apply_palette()`.
--   3. Diffs captured vs re-derived, slot by slot.
--   4. Re-runs the structural/contrast checks.
--
-- Exits non-zero on any mismatch.

local script_dir = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:gsub('^@', ''), ':h')
package.path = script_dir .. '/?.lua;' .. package.path

-- `mini.colors` (used for Oklch math) comes from the vendored mini.nvim clone.
vim.opt.rtp:prepend(vim.fn.fnamemodify(script_dir, ':h') .. '/repos/mini.nvim')

local lib = require('lib')

local argv = _G.arg or {}
local opts = { check_source = false, dump = nil, apply = false }
for i, a in ipairs(argv) do
  if a == '--source' then opts.check_source = true end
  if a == '--apply' then opts.apply = true end
  if a == '--dump' then opts.dump = argv[i + 1] end
end

local failures = {}

local function fail(fmt, ...)
  failures[#failures + 1] = fmt:format(...)
end

-- Load a generated color scheme in a sandbox ----------------------------------

--- @return table|nil { palette, name, background, path }
local function load_scheme(path)
  local source = lib.read_file(path)
  local chunk, err = loadstring(source, '@' .. path)
  if not chunk then return nil, err end

  local captured = { background = nil, hl = {} }
  local fake_vim = {
    api = {
      nvim_set_hl = function(_, group, data) captured.hl[group] = data end,
      nvim_get_hl = function(_, opts) return captured.hl[opts.name] or { fg = 0 } end,
    },
    o = setmetatable({}, {
      __index = function(_, k) return captured[k] end,
      __newindex = function(_, k, v) captured[k] = v end,
    }),
    g = setmetatable({}, {
      __index = function(_, k) return captured[k] end,
      __newindex = function(_, k, v) captured[k] = v end,
    }),
  }
  local env = {
    vim = fake_vim,
    require = function(name)
      if name == 'mini.hues' then
        return {
          apply_palette = function(palette)
            captured.palette = palette
            return nil
          end,
        }
      end
      error('generated file must not require ' .. vim.inspect(name))
    end,
  }
  setmetatable(env, { __index = _G })
  setfenv(chunk, env)

  local ok, err2 = pcall(chunk)
  if not ok then return nil, err2 end
  if type(captured.palette) ~= 'table' then return nil, 'no palette captured' end
  if type(captured.colors_name) ~= 'string' then return nil, 'g:colors_name not set' end

  return {
    palette = captured.palette,
    name = captured.colors_name,
    background = captured.background,
    hl = captured.hl,
    path = path,
  }
end

-- Source drift ---------------------------------------------------------------

local snapshot = lib.read_snapshot()
local entries = snapshot.themes

if opts.check_source then
  if vim.fn.filereadable(lib.rex_themes_path) == 0 then
    fail('--source given but %s is not readable', lib.rex_themes_path)
  else
    local live = lib.read_rex_themes()
    local live_by_id = {}
    for _, e in ipairs(live) do live_by_id[e.id] = e end
    if #live ~= #entries then fail('Rex now has %d themes, snapshot has %d', #live, #entries) end
    for _, old in ipairs(entries) do
      local new = live_by_id[old.id]
      if not new then
        fail('theme %s disappeared from Rex', old.id)
      else
        if not vim.deep_equal(old.tokens, new.tokens) then fail('theme %s: tokens changed since snapshot', old.id) end
        if old.background ~= new.background or old.foreground ~= new.foreground then
          fail('theme %s: background/foreground changed since snapshot', old.id)
        end
        if not vim.deep_equal(old.ansi, new.ansi) then fail('theme %s: ANSI palette changed since snapshot', old.id) end
        if old.appearance ~= new.appearance then fail('theme %s: appearance changed since snapshot', old.id) end
      end
    end
    for _, e in ipairs(live) do
      local known = false
      for _, o in ipairs(entries) do
        if o.id == e.id then known = true break end
      end
      if not known then fail('new Rex theme not covered by the pack: %s', e.id) end
    end
  end
end

-- Palette diff ----------------------------------------------------------------

local stats = { checked = 0, slots = 0 }
local report = {}

for _, entry in ipairs(entries) do
  local expected, origin = lib.build_palette(entry)
  local path = lib.scheme_path(entry.id)
  local scheme_name = lib.scheme_name(entry.id)

  if vim.fn.filereadable(path) == 0 then
    fail('%s: missing file %s', entry.id, path)
  else
    local actual, err = load_scheme(path)
    if not actual then
      fail('%s: cannot load %s (%s)', entry.id, path, err)
    else
      stats.checked = stats.checked + 1

      if actual.name ~= scheme_name then
        fail('%s: vim.g.colors_name is %q, expected %q', entry.id, actual.name, scheme_name)
      end
      if actual.background ~= entry.appearance then
        fail('%s: vim.o.background is %q, expected %q', entry.id, actual.background, entry.appearance)
      end

      -- No extra slots.
      for key in pairs(actual.palette) do
        if expected[key] == nil then fail('%s: unexpected slot %q', entry.id, key) end
      end

      for _, key in ipairs(lib.palette_order) do
        stats.slots = stats.slots + 1
        local got, want = actual.palette[key], expected[key]
        if want == nil then
          fail('%s: missing slot %q', entry.id, key)
        elseif got ~= want then
          fail('%s.%s: file has %s, Rex gives %s', entry.id, key, tostring(got), tostring(want))
        end
      end

      -- Transparency: Normal has no background, NormalNC follows it, and every
      -- inverse-text group uses the pane background instead of the canvas hex.
      local pane = entry.tokens.terminalBg
      local normal = actual.hl.Normal
      if type(normal) ~= 'table' then
        fail('%s: Normal is not redefined', entry.id)
      else
        if normal.bg ~= 'NONE' then fail('%s: Normal bg is %s, expected NONE', entry.id, tostring(normal.bg)) end
        if normal.fg ~= expected.fg then fail('%s: Normal fg is %s, expected %s', entry.id, tostring(normal.fg), expected.fg) end
      end
      local normal_nc = actual.hl.NormalNC
      if type(normal_nc) ~= 'table' or normal_nc.link ~= 'Normal' then
        fail('%s: NormalNC does not link to Normal', entry.id)
      end
      for _, group in ipairs(lib.inverse_groups()) do
        local hl = actual.hl[group]
        if type(hl) ~= 'table' then
          fail('%s: %s was not retargeted', entry.id, group)
        elseif hl.fg ~= pane then
          fail('%s: %s fg is %s, expected pane %s', entry.id, group, tostring(hl.fg), pane)
        end
      end

      -- Consistency checks on the *file* contents, not the derived ones.
      for _, problem in ipairs(lib.check_palette(entry, actual.palette)) do
        failures[#failures + 1] = problem
      end

      report[#report + 1] = { entry = entry, palette = actual.palette, origin = origin }
    end
  end
end

-- Stale files ----------------------------------------------------------------

local known = {}
for _, entry in ipairs(entries) do known[lib.scheme_name(entry.id)] = true end
for _, path in ipairs(vim.fn.globpath(lib.colors_dir, '*.lua', false, true)) do
  local name = vim.fn.fnamemodify(path, ':t:r')
  if not known[name] then fail('stale color scheme file without a Rex theme: %s', path) end
end

-- End-to-end: apply each scheme through the real `mini.hues` ---------------

if opts.apply then
  vim.opt.rtp:append(lib.root)

  local function int(hex) return tonumber(hex:sub(2), 16) end

  -- slot -> highlight group it must land on (checked through links).
  local EXPECT = {
    { 'Normal', 'fg', 'fg' },
    { 'CursorLine', 'bg', 'bg_mid' },
    { 'ColorColumn', 'bg', 'bg_mid2' },
    { 'Visual', 'bg', 'bg_mid2' },
    { 'LineNr', 'fg', 'bg_mid2' },
    { 'Comment', 'fg', 'fg_mid2' },
    { 'Folded', 'fg', 'fg_mid2' }, { 'Folded', 'bg', 'bg_edge' },
    { 'NormalFloat', 'bg', 'bg_edge' },
    { 'StatusLine', 'fg', 'fg_mid' }, { 'StatusLine', 'bg', 'accent_bg' },
    { 'StatusLineNC', 'fg', 'fg_mid' }, { 'StatusLineNC', 'bg', 'bg_edge' },
    { 'FloatBorder', 'fg', 'accent' }, { 'FloatBorder', 'bg', 'bg_edge' },
    { 'Search', 'bg', 'accent' },
    { 'ErrorMsg', 'fg', 'red' },
    { 'WarningMsg', 'fg', 'yellow' },
    { 'Directory', 'fg', 'azure' },
    { 'DiffAdd', 'bg', 'green_bg' },
    { 'DiffChange', 'bg', 'cyan_bg' },
    { 'DiffDelete', 'bg', 'red_bg' },
    { 'DiffText', 'bg', 'yellow_bg' },
    { 'Substitute', 'bg', 'blue' },
    { 'Title', 'fg', 'accent' },
  }

  for _, row in ipairs(report) do
    local entry, name = row.entry, lib.scheme_name(row.entry.id)
    local ok, err = pcall(vim.cmd, 'colorscheme ' .. name)
    if not ok then
      fail('%s: :colorscheme failed (%s)', entry.id, err)
    else
      stats.applied = (stats.applied or 0) + 1
      if vim.g.colors_name ~= name then fail('%s: g:colors_name is %q after load', entry.id, vim.g.colors_name) end
      if vim.o.background ~= entry.appearance then fail('%s: background is %q after load', entry.id, vim.o.background) end

      for _, spec in ipairs(EXPECT) do
        local group, channel, slot = spec[1], spec[2], spec[3]
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        local got = hl[channel]
        if got ~= int(row.palette[slot]) then
          fail('%s: %s.%s is %s, expected %s (%s)', entry.id, group, channel,
            got and ('#%06x'):format(got) or 'nil', row.palette[slot], slot)
        end
      end

      local normal_applied = vim.api.nvim_get_hl(0, { name = 'Normal', link = false })
      if normal_applied.bg ~= nil then
        fail('%s: Normal has a background after apply', entry.id)
      end
      local pane_applied = tonumber(entry.tokens.terminalBg:sub(2), 16)
      local search_applied = vim.api.nvim_get_hl(0, { name = 'Search', link = false })
      if search_applied.fg ~= pane_applied then
        fail('%s: Search fg is %s, expected pane %s', entry.id,
          search_applied.fg and ('#%06x'):format(search_applied.fg) or 'nil', entry.tokens.terminalBg)
      end

      -- `mini.hues` derives the terminal palette from the same slots.
      for _, spec in ipairs({ { 1, 'red' }, { 2, 'green' }, { 3, 'yellow' }, { 4, 'azure' }, { 5, 'purple' }, { 6, 'cyan' } }) do
        local got = vim.g['terminal_color_' .. spec[1]]
        if got ~= row.palette[spec[2]] then
          fail('%s: terminal_color_%d is %s, expected %s (%s)', entry.id, spec[1], tostring(got),
            row.palette[spec[2]], spec[2])
        end
      end
    end
  end
end

-- Report ---------------------------------------------------------------------

local function pad(s, n)
  s = tostring(s)
  return s .. string.rep(' ', math.max(0, n - #s))
end

local function print_theme(row)
  local p = row.palette
  io.write(('\n%s -- Rex "%s" (%s)\n'):format(lib.scheme_name(row.entry.id), row.entry.name, row.entry.appearance))
  local groups = {
    { 'bg', 'bg_edge', 'bg_edge2', 'bg_mid', 'bg_mid2' },
    { 'fg', 'fg_edge', 'fg_edge2', 'fg_mid', 'fg_mid2' },
    { 'accent', 'accent_bg' },
    { 'red', 'red_bg', 'orange', 'orange_bg', 'yellow', 'yellow_bg', 'green', 'green_bg' },
    { 'cyan', 'cyan_bg', 'azure', 'azure_bg', 'blue', 'blue_bg', 'purple', 'purple_bg' },
  }
  for _, g in ipairs(groups) do
    local cells = {}
    for _, key in ipairs(g) do
      cells[#cells + 1] = ('%s=%s'):format(pad(key, 9), p[key])
    end
    io.write('  ' .. table.concat(cells, '  ') .. '\n')
  end
end

if opts.dump then
  -- The color scheme name is the theme id.
  local want = opts.dump
  local found = false
  for _, row in ipairs(report) do
    if row.entry.id == want then
      found = true
      print_theme(row)
      io.write('\n  slot origin:\n')
      for _, key in ipairs(lib.palette_order) do
        io.write(('    %s %s  <- %s\n'):format(pad(key, 9), row.palette[key], row.origin[key]))
      end
      break
    end
  end
  if not found then fail('no theme with id %q', want) end
else
  local c = lib.contrast
  io.write(('%-30s %-5s %-7s %-9s %-8s %-8s %-8s %s\n'):format(
    'theme', 'mode', 'fg/bg', 'accent/bg', 'edge/bg', 'mid/bg', 'mid2/bg', 'comment/bg'))
  io.write(string.rep('-', 88) .. '\n')
  for _, row in ipairs(report) do
    local p = row.palette
    io.write(('%-30s %-5s %-7.2f %-9.2f %-8.2f %-8.2f %-8.2f %.2f\n'):format(
      row.entry.id, row.entry.appearance,
      c(p.fg, p.bg), c(p.accent, p.bg), c(p.bg_edge, p.bg), c(p.bg_mid, p.bg), c(p.bg_mid2, p.bg), c(p.fg_mid2, p.bg)))
  end
end

-- Summary --------------------------------------------------------------------

io.write(('\nchecked %d color schemes, %d slots'):format(stats.checked, stats.slots))
if stats.applied then io.write((' (%d applied through mini.hues)'):format(stats.applied)) end
io.write('\n')
if #failures > 0 then
  io.write(('%d failure(s):\n'):format(#failures))
  for _, f in ipairs(failures) do io.write('  ' .. f .. '\n') end
  os.exit(1)
end
io.write('OK: every slot matches Rex, transparency applies, and all checks pass\n')
if opts.check_source then io.write('OK: Rex tokens are unchanged since the snapshot\n') end
