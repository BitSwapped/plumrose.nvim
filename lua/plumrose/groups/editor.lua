-- Editor chrome: windows, cursor, gutter, popups, statusline, tabs, diffs.
-- Every value is a nvim_set_hl() attrs table; `link` entries follow another
-- group so restyles propagate.
local M = {}

function M.get(t, c, _config)
  local ui, diff = t.ui, t.diff
  local groups = {}

  -- Base -------------------------------------------------------------------
  groups.Normal = { fg = ui.fg, bg = ui.surface.base }
  groups.NormalNC = { link = "Normal" } -- dim_inactive moves it onto the panel surface
  groups.NormalFloat = { fg = ui.fg, bg = ui.surface.panel }
  groups.FloatBorder = { fg = ui.surface.separator, bg = ui.surface.panel }
  groups.FloatTitle = { fg = ui.accent, bg = ui.surface.panel, bold = true }
  groups.FloatShadow = { bg = ui.surface.separator }
  groups.FloatShadowThrough = { bg = ui.surface.separator }

  -- Cursor -----------------------------------------------------------------
  -- Cursor is a solid orchid block; fg/bg swap is the classic look.
  groups.Cursor = { fg = ui.cursor_fg, bg = ui.cursor }
  groups.lCursor = { link = "Cursor" } -- 'guicursor' variants share the group
  -- TermCursor / TermCursorNC live in groups/terminal.lua
  -- Cursorline stays a whisper: bg1 with 8% orchid. The number/sign/fold
  -- gutter follows the same stripe so the line reads as one surface.
  groups.CursorLine = { bg = ui.bg_cursorline }
  groups.CursorColumn = { link = "CursorLine" }
  -- ColorColumn is a stronger surface stripe than CursorLine (bg2 vs the tint).
  groups.ColorColumn = { bg = ui.surface.raised }

  -- Gutter -----------------------------------------------------------------
  groups.LineNr = { fg = ui.fg_gutter }
  groups.CursorLineNr = { fg = ui.accent, bg = ui.bg_cursorline, bold = true }
  groups.SignColumn = { fg = ui.fg_gutter, bg = ui.surface.base }
  groups.CursorLineSign = { fg = ui.fg_gutter, bg = ui.bg_cursorline }
  groups.FoldColumn = { fg = ui.fg_gutter, bg = ui.surface.base }
  groups.CursorLineFold = { fg = ui.accent, bg = ui.bg_cursorline }
  groups.Folded = { fg = ui.fg_dim, bg = ui.surface.panel, italic = true }

  -- Windows / bars -----------------------------------------------------------
  groups.WinSeparator = { fg = ui.surface.separator, bg = ui.surface.base }
  groups.VertSplit = { link = "WinSeparator" } -- legacy alias, 0.10 still has it
  groups.WinBar = { fg = ui.fg_alt, bg = ui.surface.base }
  groups.WinBarNC = { fg = ui.fg_dim, bg = ui.surface.base }
  groups.MsgArea = { fg = ui.fg_alt }
  groups.MsgSeparator = { fg = ui.surface.separator }

  groups.StatusLine = { fg = ui.fg_alt, bg = ui.surface.raised }
  groups.StatusLineNC = { fg = ui.fg_dim, bg = ui.surface.panel }
  groups.StatusLineTerm = { link = "StatusLine" }
  groups.StatusLineTermNC = { link = "StatusLineNC" }

  groups.TabLine = { fg = ui.fg_dim, bg = ui.surface.panel }
  -- Active tab: accent text on the selection tint; solid orchid stays with the cursor.
  groups.TabLineSel = { fg = ui.accent, bg = ui.bg_selection, bold = true }
  groups.TabLineFill = { fg = ui.fg_gutter, bg = ui.surface.base }

  -- Popup menu ---------------------------------------------------------------
  groups.Pmenu = { fg = ui.fg_alt, bg = ui.surface.panel }
  groups.PmenuSel = { fg = ui.fg, bg = ui.bg_selection }
  groups.PmenuSbar = { bg = ui.surface.raised }
  groups.PmenuThumb = { bg = ui.surface.separator }
  groups.PmenuMatch = { fg = ui.accent, bg = ui.surface.panel, bold = true }
  groups.PmenuMatchSel = { fg = ui.accent, bg = ui.bg_selection, bold = true }
  groups.PmenuKind = { fg = ui.fg_dim, bg = ui.surface.panel, italic = true }
  groups.PmenuKindSel = { fg = ui.fg_dim, bg = ui.bg_selection, italic = true }
  groups.WildMenu = { link = "PmenuSel" }

  -- Selection / search --------------------------------------------------------
  groups.Visual = { bg = ui.bg_selection }
  -- Non-owning selection: same hue, half the strength, so it still reads as a
  -- selection instead of a plain grey surface.
  groups.VisualNOS = { bg = ui.bg_selection_dim }
  -- Search uses a violet wash; the current match gets orchid text on a stronger tint.
  groups.Search = { fg = ui.fg, bg = ui.bg_search }
  groups.IncSearch = { fg = ui.accent, bg = ui.bg_selection, bold = true }
  groups.CurSearch = { link = "IncSearch" }
  groups.Substitute = { fg = ui.cursor_fg, bg = c.peach }

  -- Messages ------------------------------------------------------------------
  groups.ModeMsg = { fg = ui.fg_dim }
  groups.MoreMsg = { fg = c.sky }
  groups.Question = { link = "MoreMsg" }
  groups.WarningMsg = { fg = c.yellow, bold = true }
  groups.ErrorMsg = { fg = c.red, bg = diff.delete_bg, bold = true }
  groups.Directory = { fg = ui.accent }
  groups.Title = { fg = ui.accent, bold = true }

  -- Concealed / filler text -----------------------------------------------------
  groups.Conceal = { fg = ui.fg_dim, italic = true }
  groups.NonText = { fg = ui.fg_gutter }
  groups.EndOfBuffer = { link = "NonText" }
  groups.Whitespace = { fg = ui.fg_gutter }
  groups.SpecialKey = { link = "NonText" }

  -- Matching -----------------------------------------------------------------
  -- Color just the paren itself, no background fill (catppuccin-style).
  groups.MatchParen = { fg = ui.accent, bold = true }

  -- Quickfix -------------------------------------------------------------------
  groups.QuickFixLine = { bg = ui.surface.raised, bold = true }
  groups.qfLineNr = { fg = ui.fg_dim }
  groups.qfFileName = { fg = ui.fg_alt }

  -- Spelling: `sp` sets the undercurl color. :help nvim_set_hl()
  groups.SpellBad = { sp = t.diag.error, undercurl = true }
  groups.SpellCap = { sp = t.diag.warn, undercurl = true }
  groups.SpellRare = { sp = c.violet, undercurl = true }
  groups.SpellLocal = { sp = t.diag.hint, undercurl = true }

  -- Diff ------------------------------------------------------------------------
  groups.DiffAdd = { fg = diff.add, bg = diff.add_bg }
  groups.DiffChange = { fg = diff.change, bg = diff.change_bg }
  groups.DiffDelete = { fg = diff.delete, bg = diff.delete_bg }
  groups.DiffText = { fg = ui.fg_alt, bg = diff.change_bg, bold = true }
  -- vim's own diff syntax groups
  groups.diffAdded = { link = "DiffAdd" }
  groups.diffChanged = { link = "DiffChange" }
  groups.diffRemoved = { link = "DiffDelete" }
  groups.diffOldFile = { fg = t.diag.warn }
  groups.diffNewFile = { fg = diff.add }
  groups.diffFile = { fg = ui.accent, bold = true }
  groups.diffLine = { fg = ui.fg_dim }
  groups.diffIndexLine = { fg = ui.fg_dim }
  groups.diffSubname = { fg = ui.fg_alt }
  -- inline-diff groups (0.10): used by :diffput-style previews and :Inspect
  groups.Added = { fg = diff.add, bg = diff.add_bg }
  groups.Changed = { fg = diff.change, bg = diff.change_bg }
  groups.Removed = { fg = diff.delete, bg = diff.delete_bg }

  return groups
end

return M
