-- Terminal groups. The ANSI palette 0..15 (theme.term) is applied in
-- init.lua as vim.g.terminal_color_0..15 (:help terminal_color_0) — those
-- are globals, not highlight groups, so they cannot live in a group module.
local M = {}

function M.get(t, _c, _config)
  local ui = t.ui
  return {
    TermCursor = { link = "Cursor" },
    TermCursorNC = { fg = ui.cursor, bg = ui.surface.panel },
  }
end

return M
