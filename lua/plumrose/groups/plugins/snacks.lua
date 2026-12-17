-- snacks.nvim. Covers the modules you actually see: window chrome,
-- dashboard, notifier, indent, input, scratch, statuscolumn, zen and dim
-- (picker/gh/profiler groups intentionally left out; they link to core
-- groups by default anyway).
local palette = require("plumrose.palette")

local M = {}

-- notifier levels -> { normal, border/title, icon }
local LEVELS = {
  Trace = "fg_gutter",
  Debug = "fg_gutter",
  Info = "info",
  Warn = "warn",
  Error = "error",
}

function M.get(t, c, _config)
  local ui, s, d = t.ui, t.syn, t.diag
  local backdrop = palette.darken(ui.surface.base, 0.40)

  local groups = {
    -- Window chrome
    SnacksNormal = { fg = ui.fg_alt, bg = ui.surface.panel },
    SnacksNormalNC = { fg = ui.fg_alt, bg = ui.surface.panel },
    SnacksTitle = { fg = ui.accent, bg = ui.surface.panel, bold = true },
    SnacksBackdrop = { bg = backdrop },
    SnacksFooter = { fg = ui.fg_dim, bg = ui.surface.panel },
    SnacksFooterKey = { fg = d.info },
    SnacksFooterDesc = { fg = ui.fg_dim },
    SnacksWinBar = { fg = ui.accent },
    SnacksWinBarNC = { fg = ui.fg_dim },
    SnacksWinKey = { fg = s.keyword },
    SnacksWinKeySep = { fg = ui.fg_gutter },
    SnacksWinKeyDesc = { fg = s.func },
    SnacksWinSeparator = { fg = ui.surface.separator },

    -- Dashboard
    SnacksDashboardNormal = { link = "Normal" },
    SnacksDashboardTerminal = { link = "Normal" },
    SnacksDashboardTitle = { fg = ui.accent, bold = true },
    SnacksDashboardHeader = { fg = ui.accent, bold = true },
    SnacksDashboardIcon = { fg = ui.accent },
    SnacksDashboardKey = { fg = s.number, bold = true },
    SnacksDashboardDesc = { fg = ui.fg_alt },
    SnacksDashboardDir = { fg = s.module },
    SnacksDashboardFile = { fg = ui.fg_alt, bold = true },
    SnacksDashboardSpecial = { fg = s.special },
    SnacksDashboardFooter = { fg = s.preproc, italic = true },

    -- Indent (same vocabulary as ibl.lua)
    SnacksIndent = { fg = ui.surface.separator, nocombine = true },
    SnacksIndentBlank = { fg = ui.surface.separator, nocombine = true },
    SnacksIndentScope = { fg = ui.bg_selection, nocombine = true },
    SnacksIndentChunk = { fg = ui.bg_selection, nocombine = true },

    -- Dim (out of scope)
    SnacksDim = { fg = ui.fg_gutter },

    -- Input
    SnacksInputNormal = { fg = ui.fg_alt, bg = ui.surface.panel },
    SnacksInputIcon = { fg = d.hint },
    SnacksInputBorder = { fg = d.info, bg = ui.surface.panel },
    SnacksInputTitle = { fg = d.info, bg = ui.surface.panel, bold = true },
    SnacksInputPrompt = { fg = d.info },

    -- Scratch / statuscolumn / zen
    SnacksScratchTitle = { fg = ui.accent, bold = true },
    SnacksStatusColumnMark = { fg = d.hint },
    SnacksZenIcon = { fg = d.warn },
  }

  -- Notifier: Normal / Border / Title / Icon per level
  for _, level in ipairs({ "Trace", "Debug", "Info", "Warn", "Error" }) do
    local hue = d[LEVELS[level]]
    groups["SnacksNotifier" .. level] = { fg = ui.fg_alt }
    groups["SnacksNotifierBorder" .. level] = { fg = hue }
    groups["SnacksNotifierTitle" .. level] = { fg = hue, bold = true }
    groups["SnacksNotifierIcon" .. level] = { fg = hue }
  end
  groups.SnacksNotifierHistory = { fg = ui.fg_alt }
  groups.SnacksNotifierHistoryTitle = { fg = ui.accent, bold = true }
  groups.SnacksNotifierHistoryDateTime = { fg = ui.fg_dim }
  groups.SnacksNotifierMinimal = { fg = ui.fg_alt, bg = ui.surface.panel }

  return groups
end

return M
