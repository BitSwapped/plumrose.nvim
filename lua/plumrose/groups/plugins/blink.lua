-- blink.cmp completion UI. Group list verified against blink's
-- lua/blink/cmp/highlights.lua (main/v1): static groups below plus the
-- per-kind `BlinkCmpKind<Kind>` set generated from the 25 standard LSP kinds.
local kinds = require("plumrose.groups.plugins.kinds")

local M = {}

function M.get(t, _c, _config)
  local ui = t.ui

  local groups = {
    -- menu
    BlinkCmpMenu = { fg = ui.fg_alt, bg = ui.surface.panel },
    BlinkCmpMenuBorder = { fg = ui.surface.separator, bg = ui.surface.panel },
    BlinkCmpMenuSelection = { fg = ui.fg, bg = ui.bg_selection },

    -- label / text of an item
    BlinkCmpLabel = { fg = ui.fg },
    BlinkCmpLabelMatch = { fg = ui.accent, bold = true },
    BlinkCmpLabelDeprecated = { fg = ui.fg_gutter, strikethrough = true },
    BlinkCmpLabelDetail = { fg = ui.fg_dim },
    BlinkCmpLabelDescription = { fg = ui.fg_dim },
    BlinkCmpSource = { fg = ui.fg_gutter },

    -- scrollbar
    BlinkCmpScrollBarThumb = { bg = ui.surface.separator },
    BlinkCmpScrollBarGutter = { bg = ui.surface.panel },

    -- inline ghost text
    BlinkCmpGhostText = { fg = ui.fg_gutter },

    -- documentation / signature windows
    BlinkCmpDoc = { link = "NormalFloat" },
    BlinkCmpDocBorder = { link = "FloatBorder" },
    BlinkCmpDocSeparator = { fg = ui.surface.separator },
    BlinkCmpDocCursorLine = { bg = ui.bg_cursorline },
    BlinkCmpSignatureHelp = { link = "NormalFloat" },
    BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
    BlinkCmpSignatureHelpActiveParameter = { fg = ui.accent, bold = true },

    -- kind base (per-kind groups follow below)
    BlinkCmpKind = { fg = t.syn.builtin },
  }

  -- BlinkCmpKindFunction, BlinkCmpKindClass, ... (25 LSP kinds)
  for group, attrs in pairs(kinds.groups("BlinkCmpKind", t)) do
    groups[group] = attrs
  end

  return groups
end

return M
