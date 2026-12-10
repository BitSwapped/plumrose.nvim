-- fzf-lua. Group list taken from the `hls` table of fzf-lua's
-- lua/fzf-lua/defaults.lua (window chrome, headers, buffer/file listings,
-- scrollbars and the embedded fzf colors), mapped onto plumrose roles.
local palette = require("plumrose.palette")

local M = {}

function M.get(t, c, _config)
  local ui, s = t.ui, t.syn
  local backdrop = palette.darken(c.bg0, 0.40)

  return {
    -- Window chrome
    FzfLuaNormal = { fg = ui.fg_alt, bg = ui.bg_float },
    FzfLuaBorder = { fg = ui.border, bg = ui.bg_float },
    FzfLuaTitle = { fg = ui.accent, bg = ui.bg_float, bold = true },
    FzfLuaTitleFlags = { fg = ui.fg_dim, bg = ui.bg_float },
    FzfLuaBackdrop = { bg = backdrop },
    FzfLuaHelpNormal = { fg = ui.fg_alt, bg = ui.bg_float },
    FzfLuaHelpBorder = { fg = ui.border, bg = ui.bg_float },
    FzfLuaPreviewNormal = { fg = ui.fg_alt, bg = ui.bg_float },
    FzfLuaPreviewBorder = { fg = ui.border, bg = ui.bg_float },
    FzfLuaPreviewTitle = { fg = ui.accent, bg = ui.bg_float, bold = true },

    -- Cursor / lines
    FzfLuaCursor = { fg = ui.cursor_fg, bg = ui.accent },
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
    FzfLuaScrollBorderEmpty = { fg = c.bg3 },
    FzfLuaScrollBorderFull = { fg = ui.border },
    FzfLuaScrollFloatEmpty = { fg = c.bg3 },
    FzfLuaScrollFloatFull = { fg = ui.border },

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
    FzfLuaFzfSeparator = { fg = ui.border },
    FzfLuaFzfBorder = { fg = ui.border },
    FzfLuaFzfScrollbar = { fg = ui.border },
    FzfLuaFzfGutter = { fg = c.bg3 },
    FzfLuaFzfQuery = { fg = ui.fg },
  }
end

return M
