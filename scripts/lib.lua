-- Shared helpers for the `mini.hues` -> Rex color scheme pack.
--
-- Responsibilities:
--   * read Rex's SuperUI design tokens (`themes.json`)
--   * reduce a Rex theme to the tokens a `mini.hues` palette can express
--   * build the 28-slot `mini.hues` palette with full provenance
--   * serialize/deserialize the frozen token snapshot
--
-- Everything here is pure Lua + `mini.colors` (no UI state), so it can be
-- required from a `nvim -l` script.

local M = {}

local colors = require('mini.colors')

-- Paths -----------------------------------------------------------------------

M.root = (function()
  local src = debug.getinfo(1, 'S').source:gsub('^@', '')
  return vim.fn.fnamemodify(src, ':h:h')
end)()

local bundle = '/Applications/Rex.app/Contents/Resources/SuperUI_SuperDesignTokens.bundle/Contents/Resources'

M.rex_themes_path = bundle .. '/themes.json'
M.snapshot_path = M.root .. '/themes.json'
M.colors_dir = M.root .. '/colors'

-- Color schemes are named after the Rex theme id

-- Palette layout --------------------------------------------------------------
--
-- Exactly the 28 fields consumed by `require('mini.hues').apply_palette()`.
-- Order is the order used in generated files.

M.palette_order = {
  'bg', 'bg_edge', 'bg_edge2', 'bg_mid', 'bg_mid2',
  'fg', 'fg_edge', 'fg_edge2', 'fg_mid', 'fg_mid2',
  'accent', 'accent_bg',
  'red', 'red_bg', 'orange', 'orange_bg', 'yellow', 'yellow_bg', 'green', 'green_bg',
  'cyan', 'cyan_bg', 'azure', 'azure_bg', 'blue', 'blue_bg', 'purple', 'purple_bg',
}

-- Color parsing ---------------------------------------------------------------

--- Normalize a CSS color string to lowercase `#rrggbb`.
--- Understands the formats used in Rex's `cssVariables`:
---   `#rrggbb`, `r g b`, `rgb(r g b)`, `rgb(r g b / a)`
--- Alpha is intentionally dropped: `mini.hues` palettes are opaque.
function M.to_hex(s)
  if type(s) ~= 'string' then return nil end
  local hex = s:match('^(#%x%x%x%x%x%x)$')
  if hex then return hex:lower() end
  local r, g, b = s:match('^rgb%(%s*(%d+)%s+(%d+)%s+(%d+)')
  if not r then r, g, b = s:match('^(%d+)%s+(%d+)%s+(%d+)$') end
  if not r then return nil end
  return string.format('#%02x%02x%02x', tonumber(r), tonumber(g), tonumber(b))
end

function M.assert_hex(hex, what)
  if type(hex) ~= 'string' or not hex:find('^#%x%x%x%x%x%x$') then
    error(('invalid hex for %s: %s'):format(what, vim.inspect(hex)), 2)
  end
  return hex
end

local function rgb8(hex)
  local r, g, b = hex:match('^#(%x%x)(%x%x)(%x%x)$')
  return tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)
end
M.rgb8 = rgb8

--- WCAG relative luminance (0..1)
function M.luminance(hex)
  local function channel(v)
    v = v / 255
    return v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
  end
  local r, g, b = rgb8(hex)
  return 0.2126 * channel(r) + 0.7152 * channel(g) + 0.0722 * channel(b)
end

--- WCAG contrast ratio (1..21)
function M.contrast(a, b)
  local la, lb = M.luminance(a), M.luminance(b)
  if la < lb then la, lb = lb, la end
  return (la + 0.05) / (lb + 0.05)
end

-- Oklch helpers ---------------------------------------------------------------

--- Oklch of a hex color: `{ l = 0..100, c = >=0, h = 0..360|nil }`
function M.oklch(hex) return colors.convert(hex, 'oklch') end

function M.lightness(hex) return M.oklch(hex).l end

--- Build a hex color from Oklch (gamut-clipped by `mini.colors`).
local function from_oklch(l, c, h) return colors.convert({ l = l, c = c, h = h or 0 }, 'hex') end
M.from_oklch = from_oklch

--- Perceptual (Oklab) midpoint of two colors.
--- Used to synthesize hues a Rex theme has no ANSI slot for.
function M.midpoint(a, b)
  local x, y = colors.convert(a, 'oklab'), colors.convert(b, 'oklab')
  local mid = { l = 0.5 * (x.l + y.l), a = 0.5 * (x.a + y.a), b = 0.5 * (x.b + y.b) }
  return colors.convert(mid, 'hex')
end

--- Signed distance in Oklch lightness from `bg`.
function M.lightness_delta(hex, bg) return M.lightness(hex) - M.lightness(bg) end

-- Reading Rex tokens ----------------------------------------------------------

-- Rex token -> `cssVariables` key. `semantic` holds the same colors as
-- display-p3 floats; `cssVariables` holds them already converted to sRGB 8-bit,
-- which is what a terminal (and Neovim) actually renders. We use sRGB.
local CSS_TOKENS = {
  surface = '--super-pane',
  terminalBg = '--super-term-bg',
  surfaceRaised = '--super-raised',
  strokeSubtle = '--super-border',
  stroke = '--super-border-strong',
  content = '--super-text',
  contentSecondary = '--super-text-secondary',
  contentTertiary = '--super-text-tertiary',
  accent = '--super-accent',
  accentContainer = '--super-accent-container',
  terminalBright = '--super-tt-15',
  selectionForeground = '--super-tt-selection-foreground',
  dangerContainer = '--super-danger-container',
  successContainer = '--super-success-container',
  warningContainer = '--super-warning-container',
  infoContainer = '--super-info-container',
}

M.css_tokens = CSS_TOKENS

--- Reduce a raw theme object from `themes.json` to the tokens we need.
--- @param raw table theme entry from Rex's `themes.json`
--- @return table entry snapshot entry (see `M.snapshot_*`)
function M.reduce(raw)
  local cv = raw.cssVariables
  if type(cv) ~= 'table' then error(('theme %s has no cssVariables'):format(raw.id), 2) end

  local ansi = {}
  for i = 0, 15 do
    ansi[i + 1] = M.assert_hex(M.to_hex(raw.source.ansi[i + 1]), ('%s ansi%d'):format(raw.id, i))
  end

  local tokens = {}
  for name, css in pairs(CSS_TOKENS) do
    tokens[name] = M.assert_hex(M.to_hex(cv[css]), ('%s %s (%s)'):format(raw.id, name, css))
  end

  -- `source.background`/`foreground` are the values Rex itself advertises for
  -- the theme (and what it hands to the terminal). They equal `--super-bg`
  -- (canvas) and `--super-text` (content) for 39/41 themes; the two "Merino"
  -- themes use their terminal background instead, which is also the sane pick.
  return {
    id = raw.id,
    name = raw.name,
    appearance = raw.appearance,
    background = M.assert_hex(M.to_hex(raw.source.background), raw.id .. ' background'),
    foreground = M.assert_hex(M.to_hex(raw.source.foreground), raw.id .. ' foreground'),
    ansi = ansi,
    tokens = tokens,
  }
end

-- Building a mini.hues palette -------------------------------------------------

-- Short provenance labels written as comments next to each generated value.
-- They name the Rex token a slot was taken from, or how it was synthesized.
local TOKEN_LABEL = {
  bg_edge = 'surface',
  bg_edge2 = 'surfaceRaised',
  bg_mid = 'strokeSubtle',
  bg_mid2 = 'stroke',
  fg_mid = 'contentSecondary',
  fg_mid2 = 'contentTertiary',
  accent = 'accent',
  accent_bg = 'accentContainer',
}

-- mini.hues slot <- ANSI index (1 based: ansi[2] == ANSI color 1 == red).
-- This is not a guess: Rex aliases the same colors as `danger`, `success`,
-- `warning` and `info`, so the ANSI numbering matches mini.hues' semantics.
local ANSI_SLOTS = {
  { key = 'red', ansi = 2 },
  { key = 'yellow', ansi = 4 },
  { key = 'green', ansi = 3 },
  { key = 'cyan', ansi = 7 },
  { key = 'azure', ansi = 5 },
  { key = 'purple', ansi = 6 },
}

-- Slots with no ANSI equivalent, synthesized from their hue neighbours.
local MIDPOINT_SLOTS = {
  { key = 'orange', from = { 'red', 'yellow' } },
  { key = 'blue', from = { 'azure', 'purple' } },
}

-- `*_bg` slots that map onto a real Rex container color.
local CONTAINER_SLOTS = {
  red_bg = 'dangerContainer',
  yellow_bg = 'warningContainer',
  green_bg = 'successContainer',
  azure_bg = 'infoContainer',
}

local function mean(xs)
  local sum = 0
  for _, v in ipairs(xs) do sum = sum + v end
  return sum / #xs
end

--- Build the `mini.hues` palette for a reduced theme entry.
--- @param t table entry as returned by `M.reduce` (or read from the snapshot)
--- @return table palette map: slot -> '#rrggbb'
--- @return table provenance map: slot -> human readable origin
function M.build_palette(t)
  local ansi, tok = t.ansi, t.tokens
  local palette, origin = {}, {}

  local function set(key, hex, why)
    palette[key] = M.assert_hex(hex, ('%s.%s'):format(t.id, key))
    origin[key] = why
  end

  -- Base colors, verbatim.
  set('bg', t.background, 'source.background')
  set('fg', t.foreground, 'source.foreground')

  -- Neutral ladder from Rex's own surface/stroke/content tokens.
  for key, label in pairs(TOKEN_LABEL) do set(key, tok[label], label) end

  -- `bg_edge`/`bg_edge2` are the two raised layers. Rex keeps them ordered by
  -- elevation, but on a pure white canvas `surfaceRaised` can end up closer to
  -- the background than `surface`; `mini.hues` needs the second slot to be the
  -- stronger one, so order them by distance instead of by elevation.
  local function dist(hex) return math.abs(M.lightness_delta(hex, t.background)) end
  local near_bg, near_label, far_bg, far_label = tok.surface, 'surface', tok.surfaceRaised, 'surfaceRaised'
  if dist(near_bg) > dist(far_bg) then
    near_bg, near_label, far_bg, far_label = far_bg, far_label, near_bg, near_label
  end
  set('bg_edge', near_bg, near_label)
  set('bg_edge2', far_bg, far_label)

  -- `mini.hues` wants two "edge" steps beyond `fg`, but Rex ships at most one
  -- tone more extreme than `content` (usually the terminal's bright white on
  -- dark themes; nothing at all on light themes, where `content` already is the
  -- extreme). Both slots therefore use the most extreme text tone available.
  local candidates = {
    { tok.terminalBright, 'tt-15' },
    { ansi[1], 'ansi0' },
    { tok.selectionForeground, 'tt-selection-fg' },
    { t.foreground, 'content' },
  }
  local best, best_label = candidates[1][1], candidates[1][2]
  for i = 2, #candidates do
    if dist(candidates[i][1]) > dist(best) then best, best_label = candidates[i][1], candidates[i][2] end
  end
  set('fg_edge2', best, best_label)
  set('fg_edge', best, best_label)

  -- Colored text: six slots straight from ANSI, two synthesized.
  for _, slot in ipairs(ANSI_SLOTS) do
    set(slot.key, ansi[slot.ansi], ('ansi%d'):format(slot.ansi - 1))
  end
  for _, slot in ipairs(MIDPOINT_SLOTS) do
    local a, b = palette[slot.from[1]], palette[slot.from[2]]
    set(slot.key, M.midpoint(a, b), ('%s+%s'):format(slot.from[1], slot.from[2]))
  end

  -- Background variants. Rex has real "container" colors for four of the eight
  -- hues; the rest are synthesized at the container ladder position so that
  -- all eight diff/palette backgrounds share one lightness and chroma budget.
  local container_keys = { 'dangerContainer', 'successContainer', 'warningContainer', 'infoContainer', 'accentContainer' }
  local ls, cs = {}, {}
  for _, name in ipairs(container_keys) do
    local lch = M.oklch(tok[name])
    ls[#ls + 1], cs[#cs + 1] = lch.l, lch.c
  end
  local ladder_l, ladder_c = mean(ls), mean(cs)

  for _, slot in ipairs(ANSI_SLOTS) do
    local bg_key = slot.key .. '_bg'
    if CONTAINER_SLOTS[bg_key] then
      set(bg_key, tok[CONTAINER_SLOTS[bg_key]], CONTAINER_SLOTS[bg_key])
    end
  end
  for _, key in ipairs({ 'red', 'orange', 'yellow', 'green', 'cyan', 'azure', 'blue', 'purple' }) do
    if not palette[key .. '_bg'] then
      local lch = M.oklch(palette[key])
      local c = lch.c > 0 and math.min(ladder_c, lch.c) or 0
      set(key .. '_bg', from_oklch(ladder_l, c, lch.h), 'container ladder')
    end
  end

  return palette, origin
end

-- Consistency checks -----------------------------------------------------------

--- Structural sanity checks that must hold for every generated palette.
--- @return table list of problem strings (empty when all good)
function M.check_palette(t, palette)
  local problems = {}
  local function add(fmt, ...) problems[#problems + 1] = ('%s: '):format(t.id) .. fmt:format(...) end
  local dist = function(k) return math.abs(M.lightness_delta(palette[k], palette.bg)) end

  for _, key in ipairs(M.palette_order) do
    if type(palette[key]) ~= 'string' then add('missing slot %s', key) end
  end

  -- Ladders must be ordered by distance from the background, otherwise a
  -- "stronger" slot would render weaker than its neighbour.
  if dist('bg_edge2') < dist('bg_edge') then add('bg_edge2 is closer to bg than bg_edge') end
  if dist('bg_mid2') <= dist('bg_mid') then add('bg_mid2 is not further from bg than bg_mid') end
  if dist('fg_mid') <= dist('fg_mid2') then add('fg_mid2 is not further from bg than fg_mid') end
  if dist('fg') <= dist('fg_mid') then add('fg_mid is not further from bg than fg') end
  if dist('fg_edge') < dist('fg') then add('fg_edge is closer to bg than fg') end

  -- Readability floors.
  local function floor(ctx, a, b, min)
    local c = M.contrast(a, b)
    if c < min then add('%s contrast %.2f < %.2f', ctx, c, min) end
  end
  floor('fg on bg', palette.fg, palette.bg, 7)
  floor('fg on bg_mid', palette.fg, palette.bg_mid, 5)
  floor('fg on bg_mid2', palette.fg, palette.bg_mid2, 3.5)
  floor('accent on bg', palette.accent, palette.bg, 3.5)
  floor('accent on accent_bg', palette.accent, palette.accent_bg, 2.5)
  floor('bg_mid on bg', palette.bg_mid, palette.bg, 1.08)
  floor('bg_mid2 on bg', palette.bg_mid2, palette.bg, 1.3)

  return problems
end

-- Serialization ----------------------------------------------------------------

local function json_escape(s)
  return '"' .. s:gsub('[%c"\\]', function(ch)
    local map = { ['"'] = '\\"', ['\\'] = '\\\\', ['\n'] = '\\n', ['\t'] = '\\t', ['\r'] = '\\r' }
    return map[ch] or ('\\u%04x'):format(ch:byte())
  end) .. '"'
end

--- Deterministic JSON encoder (sorted object keys, 2-space indent).
local function json_encode(v, indent, seen)
  seen = seen or {}
  local t = type(v)
  if t == 'nil' then return 'null' end
  if t == 'boolean' then return tostring(v) end
  if t == 'number' then
    if v == math.floor(v) and math.abs(v) < 1e15 then return ('%d'):format(v) end
    return ('%.17g'):format(v)
  end
  if t == 'string' then return json_escape(v) end
  if t ~= 'table' then return error('cannot encode ' .. t) end
  if seen[v] then error('cycle in encoded table') end
  seen[v] = true

  local is_array = true
  local n = 0
  for k in pairs(v) do
    n = n + 1
    if type(k) ~= 'number' then is_array = false end
  end
  local pad, inner = string.rep('  ', indent), string.rep('  ', indent + 1)
  local parts = {}
  if is_array then
    for i = 1, n do parts[i] = inner .. json_encode(v[i], indent + 1, seen) end
    seen[v] = nil
    if n == 0 then return '[]' end
    return '[\n' .. table.concat(parts, ',\n') .. '\n' .. pad .. ']'
  end
  local keys = {}
  for k in pairs(v) do keys[#keys + 1] = k end
  table.sort(keys)
  for _, k in ipairs(keys) do
    parts[#parts + 1] = inner .. json_escape(tostring(k)) .. ': ' .. json_encode(v[k], indent + 1, seen)
  end
  seen[v] = nil
  if #parts == 0 then return '{}' end
  return '{\n' .. table.concat(parts, ',\n') .. '\n' .. pad .. '}'
end
M.json_encode = json_encode

function M.write_file(path, content)
  vim.fn.mkdir(vim.fn.fnamemodify(path, ':h'), 'p')
  local fh = assert(io.open(path, 'w'))
  fh:write(content)
  fh:close()
end

function M.read_file(path)
  local fh = assert(io.open(path, 'r'), 'cannot read ' .. path)
  local content = fh:read('*a')
  fh:close()
  return content
end

--- Highlight groups `mini.hues` paints with `fg = p.bg` (inverse text on a
--- coloured fill). With a transparent `Normal` they must use the pane background
--- instead of the palette's canvas hex. Parsed from the vendored `mini.nvim` so
--- the list tracks the version.
function M.inverse_groups()
  local path = M.root .. '/repos/mini.nvim/lua/mini/hues.lua'
  local groups, seen = { 'Ignore' }, { Ignore = true }
  for name in M.read_file(path):gmatch("hi%('([^']+)',%s*{[^}]*fg%s*=%s*p%.bg%s*,") do
    if not seen[name] then seen[name] = true; groups[#groups + 1] = name end
  end
  table.sort(groups)
  return groups
end

--- Read Rex's `themes.json` and reduce every theme.
function M.read_rex_themes(path)
  local raw = vim.json.decode(M.read_file(path or M.rex_themes_path))
  if type(raw) ~= 'table' then error('unexpected themes.json shape') end
  local entries = {}
  for _, theme in ipairs(raw) do entries[#entries + 1] = M.reduce(theme) end
  table.sort(entries, function(a, b) return a.id < b.id end)
  return entries
end

-- Snapshot ---------------------------------------------------------------------

M.snapshot_comment = 'Frozen copy of the Rex tokens this pack is generated from.'

function M.write_snapshot(entries, extra)
  local body = { comment = M.snapshot_comment, themes = entries }
  for k, v in pairs(extra or {}) do body[k] = v end
  M.write_file(M.snapshot_path, json_encode(body, 0) .. '\n')
end

function M.read_snapshot()
  local snap = vim.json.decode(M.read_file(M.snapshot_path))
  if type(snap) ~= 'table' or type(snap.themes) ~= 'table' then error('malformed snapshot') end
  return snap
end

-- Scheme naming ----------------------------------------------------------------

function M.scheme_name(id) return id end

function M.scheme_path(id) return ('%s/%s.lua'):format(M.colors_dir, M.scheme_name(id)) end

return M
