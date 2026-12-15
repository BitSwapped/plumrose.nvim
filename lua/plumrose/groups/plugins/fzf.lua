-- fzf-lua. Group list taken from the `hls` table of fzf-lua's
-- lua/fzf-lua/defaults.lua (window chrome, headers, buffer/file listings,
-- scrollbars and the embedded fzf colors), mapped onto plumrose roles.
local palette = require("plumrose.palette")

local M = {}

function M.get(t, c, _config)
  local ui, s = t.ui, t.syn
  local backdrop = palette.darken(ui.surface.base, 0.40)

  return {
    -- Window chrome
    FzfLuaNormal = { fg = ui.fg_alt, bg = ui.surface.panel },
    FzfLuaBorder = { fg = ui.surface.separator, bg = ui.surface.panel },
    FzfLuaTitle = { fg = ui.accent, bg = ui.surface.panel, bold = true },
    FzfLuaTitleFlags = { fg = ui.fg_dim, bg = ui.surface.panel },
    FzfLuaBackdrop = { bg = backdrop },
    FzfLuaHelpNormal = { fg = ui.fg_alt, bg = ui.surface.panel },
    FzfLuaHelpBorder = { fg = ui.surface.separator, bg = ui.surface.panel },
    FzfLuaPreviewNormal = { fg = ui.fg_alt, bg = ui.surface.panel },
    FzfLuaPreviewBorder = { fg = ui.surface.separator, bg = ui.surface.panel },
    FzfLuaPreviewTitle = { fg = ui.accent, bg = ui.surface.panel, bold = true },

    -- Cursor / lines
    FzfLuaCursor = { link = "PmenuSel" },
    FzfLuaCursorLine = { bg = ui.bg_cursorline },
    FzfLuaCursorLineNr = { fg = ui.accent, bg = ui.bg_cursorline, bold = true },

    -- Headers / prompts
    FzfLuaHeaderText = { fg = ui.fg_dim },
    FzfLuaHeaderBind = { fg = s.number, bold = true },
    FzfLuaSearch = { fg = ui.accent, bold = true },
    FzfLuaLivePrompt = { fg = ui.accent, bold = true },
    FzfLuaLiveSym = { fg = s.func },
    FzfLuaTabTitle = { fg = ui.accent, bold = true },
    FzfLuaTabMarker = { fg = s.number },

    -- Path / file listings
    FzfLuaDirIcon = { fg = s.module },
    FzfLuaDirPart = { fg = ui.fg_gutter },
    FzfLuaFilePart = { fg = ui.fg_alt, bold = true },
    FzfLuaPathLineNr = { fg = ui.fg_gutter },
    FzfLuaPathColNr = { fg = ui.fg_gutter },

    -- Buffer listings
    FzfLuaBufName = { fg = ui.fg_alt, bold = true },
    FzfLuaBufLineNr = { fg = ui.fg_gutter },
    FzfLuaBufId = { fg = ui.fg_dim },
    FzfLuaBufNr = { fg = s.number },
    FzfLuaBufFlagAlt = { fg = ui.fg_gutter },
    FzfLuaBufFlagCur = { fg = ui.accent },

    -- Command listings
    FzfLuaCmdBuf = { fg = s.func },
    FzfLuaCmdEx = { fg = s.string },
    FzfLuaCmdGlobal = { fg = ui.fg_dim },

    -- Scrollbars
    FzfLuaScrollBorderEmpty = { fg = ui.surface.separator },
    FzfLuaScrollBorderFull = { fg = ui.surface.separator },
    FzfLuaScrollFloatEmpty = { fg = ui.surface.separator },
    FzfLuaScrollFloatFull = { fg = ui.surface.separator },

    -- Embedded fzf colors (the TUI inside the window)
    FzfLuaFzfNormal = { fg = ui.fg },
    FzfLuaFzfCursorLine = { bg = ui.bg_cursorline },
    FzfLuaFzfMatch = { fg = ui.accent, bold = true },
    FzfLuaFzfPrompt = { fg = s.preproc },
    FzfLuaFzfPointer = { fg = ui.accent },
    FzfLuaFzfMarker = { fg = s.number },
    FzfLuaFzfSpinner = { fg = s.special },
    FzfLuaFzfHeader = { fg = ui.fg_dim },
    FzfLuaFzfInfo = { fg = s.builtin },
    FzfLuaFzfSeparator = { fg = ui.surface.separator },
    FzfLuaFzfBorder = { fg = ui.surface.separator },
    FzfLuaFzfScrollbar = { fg = ui.surface.separator },
    FzfLuaFzfGutter = { fg = ui.surface.separator },
    FzfLuaFzfQuery = { fg = ui.fg },
  }
end

return M
