-- mini.files. Ported from the reference plugin module: floats follow
-- NormalFloat/FloatBorder, the focused title takes the accent.
local M = {}

function M.get(t, _c, _config)
  local ui, diag = t.ui, t.diag

  return {
    MiniFilesBorder = { link = "FloatBorder" },
    MiniFilesBorderModified = { fg = diag.warn },
    MiniFilesCursorLine = { link = "CursorLine" },
    MiniFilesDirectory = { link = "Directory" },
    MiniFilesFile = { fg = ui.fg_alt },
    MiniFilesNormal = { link = "NormalFloat" },
    MiniFilesTitle = { fg = ui.fg_dim, bg = ui.surface.panel },
    MiniFilesTitleFocused = { fg = ui.accent, bg = ui.surface.panel, bold = true },
  }
end

return M
