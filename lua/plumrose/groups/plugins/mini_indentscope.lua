-- mini.indentscope. The animated scope marker carries the accent so the
-- active scope reads instantly; the off-width variant follows it.
local M = {}

function M.get(t, _c, _config)
  return {
    MiniIndentscopeSymbol = { fg = t.ui.accent, nocombine = true },
    MiniIndentscopeSymbolOff = { link = "MiniIndentscopeSymbol" },
  }
end

return M
