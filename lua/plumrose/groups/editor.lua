-- Editor chrome: windows, cursor, gutter, popups, statusline, tabs, diffs.
-- Every value is a nvim_set_hl() attrs table; `link` entries follow another
-- group so restyles propagate.
local M = {}

function M.get(t, c, _config)
  local ui, diff = t.ui, t.diff
  local groups = {}

  -- Base -------------------------------------------------------------------
  groups.Normal = { fg = ui.fg, bg = ui.bg }
  groups.NormalNC = { link = "Normal" } -- phase 2: dim_inactive gives it bg_alt
  groups.NormalFloat = { fg = ui.fg, bg = ui.bg_float }
  groups.FloatBorder = { fg = ui.border, bg = ui.bg_float }
  groups.FloatTitle = { fg = ui.accent, bg = ui.bg_float, bold = true }
  groups.FloatShadow = { bg = c.bg3 }
  groups.FloatShadowThrough = { bg = c.bg3 }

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
  groups.ColorColumn = { bg = ui.bg_highlight }

  -- Gutter -----------------------------------------------------------------
  groups.LineNr = { fg = ui.fg_gutter }
  groups.CursorLineNr = { fg = ui.accent, bg = ui.bg_cursorline, bold = true }
  groups.SignColumn = { fg = ui.fg_gutter, bg = ui.bg }
  groups.CursorLineSign = { fg = ui.fg_gutter, bg = ui.bg_cursorline }
  groups.FoldColumn = { fg = ui.fg_gutter, bg = ui.bg }
  groups.CursorLineFold = { fg = ui.accent, bg = ui.bg_cursorline }
  groups.Folded = { fg = ui.fg_dim, bg = ui.bg_alt, italic = true }

  -- Windows / bars -----------------------------------------------------------
  groups.WinSeparator = { fg = ui.border, bg = ui.bg }
  groups.VertSplit = { link = "WinSeparator" } -- legacy alias, 0.10 still has it
  groups.WinBar = { fg = ui.fg_alt, bg = ui.bg }
  groups.WinBarNC = { fg = ui.fg_dim, bg = ui.bg }
  groups.MsgArea = { fg = ui.fg_alt }
  groups.MsgSeparator = { fg = ui.border }

  groups.StatusLine = { fg = ui.fg_alt, bg = ui.bg_highlight }
  groups.StatusLineNC = { fg = ui.fg_dim, bg = ui.bg_alt }
  groups.StatusLineTerm = { link = "StatusLine" }
  groups.StatusLineTermNC = { link = "StatusLineNC" }

  groups.TabLine = { fg = ui.fg_dim, bg = ui.bg_alt }
  -- Active tab: accent text on the selection tint, not a solid accent block —
  -- solid orchid is reserved for cursor/search/identity chips.
  groups.TabLineSel = { fg = ui.accent, bg = ui.bg_selection, bold = true }
  groups.TabLineFill = { fg = ui.fg_gutter, bg = ui.bg }

  -- Popup menu ---------------------------------------------------------------
  groups.Pmenu = { fg = ui.fg_alt, bg = ui.bg_alt }
  groups.PmenuSel = { fg = ui.fg, bg = ui.bg_selection }
  groups.PmenuSbar = { bg = ui.bg_highlight }
  groups.PmenuThumb = { bg = ui.border }
  groups.PmenuMatch = { fg = ui.accent, bg = ui.bg_alt, bold = true }
  groups.PmenuMatchSel = { fg = ui.accent, bg = ui.bg_selection, bold = true }
  groups.PmenuKind = { fg = ui.fg_dim, bg = ui.bg_alt, italic = true }
  groups.PmenuKindSel = { fg = ui.fg_dim, bg = ui.bg_selection, italic = true }
  groups.WildMenu = { link = "PmenuSel" }

  -- Selection / search --------------------------------------------------------
  groups.Visual = { bg = ui.bg_selection }
  -- Non-owning selection: same hue, half the strength, so it still reads as a
  -- selection instead of a plain grey surface.
  groups.VisualNOS = { bg = ui.bg_selection_dim }
  -- Search: violet-tinted wash, hue-separated from IncSearch's solid orchid
  -- so the current match pops against the other hits without extra noise.
  groups.Search = { fg = ui.fg, bg = ui.bg_search }
  -- IncSearch/CurSearch: solid orchid, bg0 text (7.2:1, user-approved).
  groups.IncSearch = { fg = ui.cursor_fg, bg = ui.accent }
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
  groups.QuickFixLine = { bg = ui.bg_highlight, bold = true }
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
