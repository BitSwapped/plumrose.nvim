-- mini.surround. Single group (lua/mini/surround.lua:1244): the temporary
-- preview of the requested surrounding, using the same restrained selection tint.
local M = {}

function M.get(t, _c, _config)
  return {
    MiniSurround = { bg = t.ui.bg_selection },
  }
end

return M
