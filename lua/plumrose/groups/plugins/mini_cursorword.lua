-- mini.cursorword. Two groups (lua/mini/cursorword.lua): occurrences of
-- the word under cursor are marked with a light accent underline instead of
-- the default plain underline, so they are findable but not noisy.
local M = {}

function M.get(t, _c, _config)
  return {
    MiniCursorword = { sp = t.ui.accent, underline = true },
    MiniCursorwordCurrent = { link = "MiniCursorword" },
  }
end

return M
