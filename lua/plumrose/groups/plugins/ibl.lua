-- indent-blankline.nvim. Ported from the reference plugin module: guides
-- sit on the border color (bg3) so they whisper, the active scope carries
-- the selection tint so it reads as "you are here". v3 (Ibl*) + v2 legacy.
local M = {}

function M.get(t, _c, _config)
  local guide = t.ui.surface.separator
  local scope = t.ui.bg_selection

  return {
    -- v3 (ibl)
    IblIndent = { fg = guide, nocombine = true },
    IblScope = { fg = scope, nocombine = true },

    -- v2 (legacy)
    IndentBlanklineChar = { fg = guide, nocombine = true },
    IndentBlanklineContextChar = { fg = scope, nocombine = true },
    IndentBlanklineSpaceChar = { fg = guide, nocombine = true },
    IndentBlanklineContextStart = { underline = true, sp = scope },
  }
end

return M
