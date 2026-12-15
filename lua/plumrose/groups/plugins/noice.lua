-- noice.nvim. Core set ported from the reference plugin module (cmdline /
-- confirm / mini / progress), extended with the rest of noice's official
-- groups (popup/split chrome, popupmenu, scrollbars, LSP progress, message
-- levels) from lua/noice/config/highlights.lua. Kind groups share the
-- palette-wide kind vocabulary (see plugins/kinds.lua).
local kinds = require("plumrose.groups.plugins.kinds")

local M = {}

function M.get(t, _c, _config)
  local ui, s, d = t.ui, t.syn, t.diag

  local groups = {
    -- Cmdline (ported)
    NoiceCmdline = { fg = ui.fg },
    NoiceCmdlineIcon = { fg = s.keyword },
    NoiceCmdlineIconSearch = { fg = s.number },
    NoiceCmdlinePrompt = { fg = ui.accent, bold = true },
    NoiceCmdlinePopup = { fg = s.func, bg = ui.surface.base },
    NoiceCmdlinePopupBorder = { fg = s.func },
    NoiceCmdlinePopupBorderSearch = { fg = s.number },
    NoiceCmdlinePopupTitle = { fg = s.keyword, bold = true },

    -- Confirm (ported)
    NoiceConfirm = { fg = ui.fg, bg = ui.surface.panel },
    NoiceConfirmBorder = { fg = ui.surface.separator },

    -- Mini (ported)
    NoiceMini = { fg = s.keyword, bg = ui.surface.panel },

    -- Progress bar (ported): done = property fill with bg0 text
    NoiceFormatProgressDone = { fg = ui.cursor_fg, bg = s.property },
    NoiceFormatProgressTodo = { bg = ui.surface.panel },

    -- Popup / split chrome
    NoicePopup = { link = "NormalFloat" },
    NoicePopupBorder = { link = "FloatBorder" },
    NoiceSplit = { link = "NormalFloat" },
    NoiceSplitBorder = { link = "FloatBorder" },

    -- Popupmenu (completion)
    NoicePopupmenu = { fg = ui.fg_alt, bg = ui.surface.panel },
    NoicePopupmenuBorder = { link = "FloatBorder" },
    NoicePopupmenuMatch = { fg = ui.accent, bold = true },
    NoicePopupmenuSelected = { fg = ui.fg, bg = ui.bg_selection },

    -- Scrollbar
    NoiceScrollbar = { bg = ui.surface.panel },
    NoiceScrollbarThumb = { bg = ui.surface.separator },

    -- Misc
    NoiceCursor = { link = "Cursor" },
    NoiceVirtualText = { fg = d.info },

    -- LSP progress
    NoiceLspProgressSpinner = { fg = s.constant },
    NoiceLspProgressTitle = { fg = ui.fg_dim },
    NoiceLspProgressClient = { fg = ui.accent, bold = true },

    -- Formatters: levels
    NoiceFormatLevelDebug = { fg = ui.fg_gutter },
    NoiceFormatLevelTrace = { fg = ui.fg_gutter },
    NoiceFormatLevelOff = { fg = ui.fg_gutter },
    NoiceFormatLevelInfo = { fg = d.info },
    NoiceFormatLevelWarn = { fg = d.warn },
    NoiceFormatLevelError = { fg = d.error },
    NoiceFormatEvent = { fg = ui.fg_gutter },
    NoiceFormatKind = { fg = ui.fg_gutter },
    NoiceFormatDate = { fg = s.special },
    NoiceFormatConfirm = { bg = ui.surface.panel },
    NoiceFormatConfirmDefault = { bg = ui.bg_selection },
    NoiceFormatTitle = { fg = ui.accent, bold = true },
  }

  -- Completion kinds: NoiceCompletionItemKind<Kind>
  for group, attrs in pairs(kinds.groups("NoiceCompletionItemKind", t)) do
    groups[group] = attrs
  end

  return groups
end

return M
