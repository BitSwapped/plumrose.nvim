-- Role map: palette slots -> semantic roles. Group modules read from here,
-- never from raw palette names, so re-tinting a role is a one-line change.
local blend = require("plumrose.palette").blend

local M = {}

function M.get(c)
  local surface = {
    base = c.bg0,
    panel = c.bg1,
    raised = c.bg2,
    separator = c.bg3,
  }

  return {
    ui = {
      fg = c.fg0,
      fg_alt = c.fg1,
      fg_dim = c.fg2,
      fg_gutter = c.fg3,
      surface = surface,
      bg_selection = c.bg3,
      bg_selection_dim = c.bg2,
      bg_cursorline = c.bg1,
      cursor = c.orchid,
      cursor_fg = c.bg0,
      accent = c.orchid,
      search_fg = c.bg0,
      search_bg = c.gold,
      current_search_fg = c.bg0,
      current_search_bg = c.peach,
      substitute_fg = c.bg0,
      substitute_bg = c.pink,
      spell_rare = c.lilac,
    },

    syn = {
      keyword = c.iris,
      ["keyword.return"] = c.pink,
      exception = c.pink,
      storage = c.lilac,
      string = c.mint,
      ["string.escape"] = c.pink,
      number = c.peach,
      boolean = c.peach,
      constant = c.gold,
      func = c.cornflower,
      builtin = c.teal,
      variable = c.fg0,
      ["variable.builtin"] = c.rose,
      type = c.gold,
      parameter = c.rose,
      property = c.mist,
      module = c.fg1,
      operator = c.fg2,
      punctuation = c.fg2,
      preproc = c.lilac,
      attribute = c.lilac,
      comment = c.fg3,
      special = c.pink,
      tag = c.pink,
      ["tag.attribute"] = c.lilac,
    },

    diag = {
      error = c.red,
      warn = c.gold,
      info = c.mist,
      hint = c.teal,
      ok = c.mint,
      -- Virtual text / virtual lines sit on a 14% wash of their own color
      -- over bg0 (Catppuccin-style), so the kind reads from the fill too.
      error_bg = blend(c.red, c.bg0, 0.14),
      warn_bg = blend(c.gold, c.bg0, 0.14),
      info_bg = blend(c.mist, c.bg0, 0.14),
      hint_bg = blend(c.teal, c.bg0, 0.14),
      ok_bg = blend(c.mint, c.bg0, 0.14),
    },

    diff = {
      add = c.mint,
      change = c.cornflower,
      delete = c.red,
      add_bg = blend(c.mint, c.bg0, 0.14),
      change_bg = blend(c.cornflower, c.bg0, 0.14),
      delete_bg = blend(c.red, c.bg0, 0.14),
      -- DiffText sits a step stronger than DiffChange: 28% cornflower on bg0.
      text_bg = blend(c.cornflower, c.bg0, 0.28),
    },

    -- Terminal ANSI 0..15; the sequence uses the renamed palette slots.
    term = {
      surface.raised, c.red, c.mint, c.gold,
      c.cornflower, c.orchid, c.teal, c.fg1,
      c.fg3, c.rose, c.mint, c.peach,
      c.mist, c.pink, c.teal, c.fg0,
    },
  }
end

return M
