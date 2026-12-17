-- LSP groups: diagnostics.
-- Virtual text and virtual lines get a restrained chip: the diagnostic color
-- over a 14% wash of itself on bg0 (the wash is built in theme.lua).
local M = {}

-- Deterministic kind order (pairs() over a dict would iterate unordered).
local KINDS = {
  { "Error", "error" },
  { "Warn", "warn" },
  { "Info", "info" },
  { "Hint", "hint" },
  { "Ok", "ok" },
}

function M.get(t, _c, _config)
  local diag = t.diag
  local groups = {}

  for _, kind in ipairs(KINDS) do
    local name, role = kind[1], kind[2]
    groups["Diagnostic" .. name] = { fg = diag[role] }
    groups["DiagnosticFloat" .. name] = { fg = diag[role], bg = t.ui.surface.panel }
    groups["DiagnosticVirtualText" .. name] = {
      fg = diag[role],
      bg = diag[role .. "_bg"],
    }
    groups["DiagnosticVirtualLines" .. name] = {
      fg = diag[role],
      bg = diag[role .. "_bg"],
    }
    groups["DiagnosticSign" .. name] = { fg = diag[role] }
    -- Underline-style diagnostics: `sp` is the underline/undercurl color.
    groups["DiagnosticUnderline" .. name] = { sp = diag[role], undercurl = true }
  end

  groups.DiagnosticDeprecated = { fg = t.ui.fg_dim, strikethrough = true }
  groups.DiagnosticUnnecessary = { fg = t.ui.fg_dim, italic = true }

  return groups
end

return M
