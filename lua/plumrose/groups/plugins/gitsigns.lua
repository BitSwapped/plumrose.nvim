-- gitsigns.nvim. Ported from the reference plugin module: sign colors carry
-- the diff hue, line highlights use the washed diff backgrounds, blame stays
-- quiet. Cul/Inline variants follow gitsigns' own group family.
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
    GitSignsAddCulLn = { bg = diff.add_bg },
    GitSignsChangeCulLn = { bg = diff.change_bg },
    GitSignsDeleteCulLn = { bg = diff.delete_bg },

    -- Inline (word) diffs
    GitSignsAddInline = { fg = diff.add, bg = diff.add_bg },
    GitSignsChangeInline = { fg = diff.change, bg = diff.change_bg },
    GitSignsDeleteInline = { fg = diff.delete, bg = diff.delete_bg },

    -- Blame
    GitSignsCurrentLineBlame = { fg = ui.fg_dim, italic = true },
  }
end

return M
