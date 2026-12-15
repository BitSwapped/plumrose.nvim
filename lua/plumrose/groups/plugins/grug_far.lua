-- grug-far.nvim. Full group list from lua/grug-far/highlights.lua
-- (verified: the *WinBorder* and a few other commonly guessed names do not
-- exist in the plugin — help/results/history windows use plain FloatBorder).
local M = {}

function M.get(t, _c, _config)
  local ui, s, d, diff = t.ui, t.syn, t.diag, t.diff

  return {
    -- Help (in-buffer header line)
    GrugFarHelpHeader = { fg = ui.fg_dim },
    GrugFarHelpHeaderKey = { fg = ui.accent },

    -- Help window
    GrugFarHelpWinHeader = { fg = ui.accent, bold = true },
    GrugFarHelpWinActionPrefix = { fg = ui.accent, bold = true },
    GrugFarHelpWinActionText = { fg = ui.fg_dim },
    GrugFarHelpWinActionKey = { fg = ui.accent },
    GrugFarHelpWinActionDescription = { fg = ui.fg_alt },

    -- Inputs
    GrugFarInputLabel = { fg = ui.accent, bold = true },
    GrugFarInputPlaceholder = { fg = ui.fg_gutter },

    -- Results
    GrugFarResultsHeader = { fg = ui.fg_dim },
    GrugFarResultsStats = { fg = ui.fg_dim },
    GrugFarResultsActionMessage = { fg = ui.fg_dim },
    GrugFarResultsMatch = { fg = ui.fg_alt, bg = diff.change_bg, bold = true },
    GrugFarResultsMatchAdded = { fg = diff.add, bg = diff.add_bg },
    GrugFarResultsMatchRemoved = { fg = diff.delete, bg = diff.delete_bg },
    GrugFarResultsPath = { fg = s.module, underline = true },
    GrugFarResultsLineNr = { fg = ui.fg_gutter },
    GrugFarResultsCursorLineNo = { fg = ui.accent, bold = true },
    GrugFarResultsColumnNr = { fg = ui.fg_gutter },
    GrugFarResultsNumbersSeparator = { fg = ui.fg_gutter },
    GrugFarResultsChangeIndicator = { fg = diff.change },
    GrugFarResultsRemoveIndicator = { fg = diff.delete },
    GrugFarResultsAddIndicator = { fg = diff.add },
    GrugFarResultsDiffSeparatorIndicator = { fg = ui.fg_gutter },
    GrugFarResultsCmdHeader = { fg = ui.fg_alt, underline = true },
    GrugFarResultsNumberLabel = { fg = ui.fg_dim },
    GrugFarResultsLongLineStr = { fg = ui.fg_gutter },

    -- Misc
    GrugFarVisualBufrange = { bg = ui.bg_selection },
    GrugFarCurrentMatch = { fg = ui.accent, bg = ui.bg_selection, bold = true },
  }
end

return M
