-- gitsigns.nvim. Ported from the reference plugin module: sign colors carry
-- the diff hue, line highlights use the washed diff backgrounds, blame stays
-- quiet. The LnInline variants sit a step stronger than the plain line tints.
local blend = require("plumrose.palette").blend

local M = {}

function M.get(t, _c, _config)
  local diff, ui = t.diff, t.ui

  return {
    -- Sign column
    GitSignsAdd = { fg = diff.add },
    GitSignsChange = { fg = diff.change },
    GitSignsDelete = { fg = diff.delete },

    -- Line number signs
    GitSignsAddNr = { fg = diff.add },
    GitSignsChangeNr = { fg = diff.change },
    GitSignsDeleteNr = { fg = diff.delete },

    -- Line highlights (washed diff tints, same recipe as DiffAdd/Change/Delete)
    GitSignsAddLn = { bg = diff.add_bg },
    GitSignsChangeLn = { bg = diff.change_bg },
    GitSignsDeleteLn = { bg = diff.delete_bg },
    GitSignsAddLnInline = { fg = ui.fg, bg = blend(diff.add, ui.surface.base, 0.28) },
    GitSignsChangeLnInline = { fg = ui.fg, bg = blend(diff.change, ui.surface.base, 0.28) },
    GitSignsDeleteLnInline = { fg = ui.fg, bg = blend(diff.delete, ui.surface.base, 0.28) },

    -- Inline (word) diffs
    GitSignsAddInline = { fg = diff.add, bg = diff.add_bg },
    GitSignsChangeInline = { fg = diff.change, bg = diff.change_bg },
    GitSignsDeleteInline = { fg = diff.delete, bg = diff.delete_bg },

    -- Blame
    GitSignsCurrentLineBlame = { fg = ui.fg_dim, italic = true },
  }
end

return M
