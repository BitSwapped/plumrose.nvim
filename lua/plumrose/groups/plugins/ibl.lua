-- indent-blankline.nvim (v3): guides sit on the border color (bg3) so they
-- whisper, the active scope carries the selection tint so it reads as
-- "you are here".
local M = {}

function M.get(t, _c, _config)
  local guide = t.ui.surface.separator
  local scope = t.ui.bg_selection

  return {
    IblIndent = { fg = guide, nocombine = true },
    IblScope = { fg = scope, nocombine = true },
  }
end

return M
