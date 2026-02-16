local M = {}

local dark = {
  bg = "#0f0f12",
  bg1 = "#202024",
  bg2 = "#393941",
  bg3 = "#505058",
  fg = "#ffffff",
  fg1 = "#d0d0d2",
  fg2 = "#b9b9be",
  fg3 = "#c0bfbc",
  gray = "#808086",
  error = "#fe303a",
  warn = "#ffae49",
  info = "#02a9ff",
  hint = "#30df81",
  added = "#30df81",
  changed = "#ffae49",
  removed = "#fe303a",
  diff_add_bg = "#132d22",
  diff_add_text = "#184d33",
  diff_del_bg = "#321317",
  diff_del_text = "#57181e",
  terminal = {
    "#0f0f12", -- black
    "#fe303a", -- red
    "#30df81", -- green
    "#fff556", -- yellow
    "#02a9ff", -- blue
    "#d559ff", -- magenta
    "#00f3ff", -- cyan
    "#808086", -- white
    "#808086", -- bright black
    "#fe303a", -- bright red
    "#30df81", -- bright green
    "#fff556", -- bright yellow
    "#02a9ff", -- bright blue
    "#d559ff", -- bright magenta
    "#00f3ff", -- bright cyan
    "#ffffff", -- bright white
  },
}

local light = {
  bg = "#ffffff",
  bg1 = "#f0f0f2",
  bg2 = "#d8d8da",
  bg3 = "#a2a2a5",
  fg = "#000000",
  fg1 = "#303030",
  fg2 = "#464646",
  fg3 = "#404040",
  gray = "#767676",
  error = "#e01b24",
  warn = "#e66100",
  info = "#2563eb",
  hint = "#017f45",
  added = "#017f45",
  changed = "#e66100",
  removed = "#e01b24",
  diff_add_bg = "#d9ebe3",
  diff_add_text = "#b2d8c6",
  diff_del_bg = "#faddde",
  diff_del_text = "#f5babc",
  terminal = {
    "#000000", -- black
    "#e01b24", -- red
    "#017f45", -- green
    "#927e00", -- yellow
    "#2563eb", -- blue
    "#cf207e", -- magenta
    "#01aacf", -- cyan
    "#767676", -- white
    "#767676", -- bright black
    "#e01b24", -- bright red
    "#017f45", -- bright green
    "#927e00", -- bright yellow
    "#2563eb", -- bright blue
    "#cf207e", -- bright magenta
    "#01aacf", -- bright cyan
    "#ffffff", -- bright white
  },
}

local accents = {
  dark = {
    default = "#02a9ff",
    ruby = "#fe303a",
    amber = "#ffae49",
    sulfur = "#fff556",
    emerald = "#30df81",
    aquamarine = "#00f3ff",
    amethyst = "#d559ff",
  },
  light = {
    default = "#2563eb",
    ruby = "#e01b24",
    amber = "#e66100",
    sulfur = "#927e00",
    emerald = "#017f45",
    aquamarine = "#01aacf",
    amethyst = "#cf207e",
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
