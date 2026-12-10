-- mason.nvim UI. Group family verified against
-- lua/mason/ui/colors.lua: headers are solid chips (bg0 text on accent
-- fills), highlight blocks are quieter washed chips.
local M = {}

function M.get(t, c, _config)
  local ui, s = t.ui, t.syn
  local backdrop = require("plumrose.palette").darken(c.bg0, 0.40)

  return {
    MasonBackdrop = { bg = backdrop },
    MasonNormal = { link = "NormalFloat" },

    -- Headers: solid chips
    MasonHeader = { fg = c.bg0, bg = s.number, bold = true },
    MasonHeaderSecondary = { fg = c.bg0, bg = s.builtin, bold = true },

    -- Highlight (clickable) text and blocks
    MasonHighlight = { fg = s.builtin },
    MasonHighlightSecondary = { fg = s.number },
    MasonHighlightBlock = { fg = s.builtin, bg = ui.bg_highlight },
    MasonHighlightBlockBold = { fg = s.builtin, bg = ui.bg_highlight, bold = true },
    MasonHighlightBlockSecondary = { fg = s.number, bg = ui.bg_highlight },
    MasonHighlightBlockBoldSecondary = { fg = s.number, bg = ui.bg_highlight, bold = true },
    MasonLink = { fg = s.func, underline = true },

    -- Muted text and blocks
    MasonMuted = { fg = ui.fg_gutter },
    MasonMutedBlock = { fg = ui.fg_gutter, bg = ui.bg_alt },
    MasonMutedBlockBold = { fg = ui.fg_gutter, bg = ui.bg_alt, bold = true },

    -- Status
    MasonHeading = { fg = ui.fg_dim, bold = true },
    MasonError = { fg = t.diag.error },
    MasonWarning = { fg = t.diag.warn },
  }
end

return M
