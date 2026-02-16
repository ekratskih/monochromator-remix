local M = {}

function M.load(mode, accent)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.o.background = mode
  vim.o.termguicolors = true

  local name = "monochromator-" .. mode
  if accent and accent ~= "default" then
    name = name .. "-" .. accent
  elseif not accent then
    name = name .. "-plain"
  end
  vim.g.colors_name = name

  local palette = require("monochromator.palette").get(mode, accent)
  local highlights = require("monochromator.highlights").get(palette)

  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  require("monochromator.terminal").set(palette)
end

return M
