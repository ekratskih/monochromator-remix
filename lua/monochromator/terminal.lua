local M = {}

function M.set(p)
  for i, color in ipairs(p.terminal) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
