-- mini.surround. Single group (lua/mini/surround.lua:1244): the temporary
-- preview of the requested surrounding. Softer than the IncSearch default —
-- the selection tint reads as "marked region", not "search hit".
local M = {}

function M.get(t, _c, _config)
  return {
    MiniSurround = { bg = t.ui.bg_selection },
  }
end

return M
