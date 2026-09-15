local M = {}

local dark = {
  bg = "NONE",
  bg1 = "NONE",
  bg2 = 8,
  bg3 = 8,
  fg = "NONE",
  fg1 = "NONE",
  fg2 = 7,
  fg3 = 7,
  gray = 15,
  error = 1,
  warn = 3,
  info = 4,
  hint = 2,
  added = 2,
  changed = 3,
  removed = 1,
  diff_add_bg = 2,
  diff_add_text = 2,
  diff_del_bg = 1,
  diff_del_text = 1,
}

local light = {
  bg = "NONE",
  bg1 = "NONE",
  bg2 = 7,
  bg3 = 7,
  fg = "NONE",
  fg1 = "NONE",
  fg2 = 8,
  fg3 = 8,
  -- 8, not 7. In a light terminal palette ANSI 7 ("white") is conventionally a
  -- pale grey -- it is what apps use for text drawn ON a coloured background --
  -- so comments set to 7 wash out against a light terminal background. 8
  -- ("bright black") is the mid grey in a light palette and is what reads here.
  -- Dark is unaffected: there gray = 15, the brightest tone, for the same
  -- reason inverted.
  gray = 8,
  error = 1,
  warn = 3,
  info = 4,
  hint = 2,
  added = 2,
  changed = 3,
  removed = 1,
  diff_add_bg = 2,
  diff_add_text = 2,
  diff_del_bg = 1,
  diff_del_text = 1,
}

local accents = {
  dark = {
    default = 4,
    ruby = 1,
    amber = 3,
    sulfur = 11,
    emerald = 2,
    aquamarine = 6,
    amethyst = 5,
  },
  light = {
    default = 4,
    ruby = 1,
    amber = 3,
    sulfur = 11,
    emerald = 2,
    aquamarine = 6,
    amethyst = 5,
  },
}

function M.get(mode, accent)
  local base = mode == "light" and light or dark
  local p = {}
  for k, v in pairs(base) do
    p[k] = v
  end
  if accent then
    p.accent = accents[mode] and accents[mode][accent] or accents[mode].default
  end
  p.plain = accent == nil
  return p
end

return M
