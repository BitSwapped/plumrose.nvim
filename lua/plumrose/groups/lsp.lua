-- LSP groups: diagnostics.
-- Virtual text gets a restrained chip: the diagnostic color itself,
-- washed toward the background (18% over bg0), so the kind is readable from
-- the fill alone but the text stays the star.
local blend = require("plumrose.palette").blend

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
    -- Washed chip: e.g. warn = blend(#f0d56d, #1f1523, 0.18) = #49402f.
    groups["DiagnosticVirtualText" .. name] = {
      fg = diag[role],
      bg = blend(diag[role], t.ui.surface.base, 0.18),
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
