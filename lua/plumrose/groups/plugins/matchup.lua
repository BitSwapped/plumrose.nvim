-- vim-matchup. Groups verified against plugin/matchup.vim: MatchParenCur
-- and MatchupVirtualText are consumed-but-not-defined (themes may define
-- them); MatchBackground only activates with
-- g:matchup_matchparen_hi_background = 1. MatchParen itself lives in
-- groups/editor.lua (paren-only: fg + bold, no background).
local M = {}

function M.get(t, _c, _config)
  local ui = t.ui

  return {
    -- the pair under the cursor: slightly stronger than MatchParen
    MatchParenCur = { fg = ui.accent, bold = true, underline = true },

    -- word-like matches (if/else/end): underline instead of bold to read as
    -- a different kind of match
    MatchWord = { fg = ui.accent, underline = true },

    -- background between matches (opt-in feature)
    MatchBackground = { bg = ui.surface.raised },

    -- offscreen virtual text (the little end-symbol)
    MatchupVirtualText = { fg = ui.accent, bold = true },
  }
end

return M
