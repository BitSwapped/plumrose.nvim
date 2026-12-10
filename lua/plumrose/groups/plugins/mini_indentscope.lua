-- mini.indentscope. Ported from the reference plugin module: guides stay on
-- the border color, but the animated scope marker carries the accent so the
-- active scope reads instantly; the prefix is fully transparent so it never
-- fights the guides.
local M = {}

function M.get(t, _c, _config)
  return {
    MiniIndentscopeSymbol = { fg = t.ui.accent, nocombine = true },
    MiniIndentscopePrefix = { nocombine = true },
  }
end

return M
