-- Role map: palette slots -> semantic roles. Group modules read from here,
-- never from raw palette names, so re-tinting a role is a one-line change.
-- Only loaded from inside load(), so the top-level require is fine.
local blend = require("plumrose.palette").blend

local M = {}

function M.get(c)
  return {
    -- Editor chrome. Derived tints (blend math shown so the palette table can
    -- document them):
    --   bg_selection  = blend(orchid, bg0, 0.28) = #583062  (user-approved)
    --   bg_search     = blend(violet, bg0, 0.30) = #4c3f66   (hue-separated
    --                   from IncSearch's solid orchid on purpose)
    --   bg_cursorline = blend(orchid, bg1, 0.08) = #392341   (bg1 kissed with
    --                   the accent: visible but tinted, not just gray-lighter)
    ui = {
      fg = c.fg0,
      fg_alt = c.fg1,
      fg_dim = c.fg2,
      fg_gutter = c.fg3,
      bg = c.bg0,
      bg_alt = c.bg1,
      bg_highlight = c.bg2,
      bg_float = c.bg1,
      bg_selection = blend(c.orchid, c.bg0, 0.28),
      bg_search = blend(c.violet, c.bg0, 0.30),
      bg_cursorline = blend(c.orchid, c.bg1, 0.08),
      cursor = c.orchid,
      cursor_fg = c.bg0,
      border = c.bg3,
      accent = c.orchid,
    },

    -- Syntax roles (the section 3 draft map, verbatim).
    syn = {
      keyword = c.orchid,
      ["keyword.return"] = c.pink,
      exception = c.pink,
      storage = c.amethyst, -- local, const
      ["string"] = c.sage,
      ["string.escape"] = c.pink,
      number = c.clay,
      boolean = c.peach,
      constant = c.gold,
      func = c.periwinkle, -- "function" is a reserved Lua word
      builtin = c.sky, -- builtin functions
      variable = c.fg0,
      ["variable.builtin"] = c.rosewater,
      type = c.gold,
      parameter = c.maroon,
      property = c.periwinkle,
      module = c.seafoam,
      operator = c.fg2,
      punctuation = c.fg2,
      preproc = c.violet,
      attribute = c.amethyst,
      comment = c.fg3,
      special = c.pink,
      tag = c.pink,
      ["tag.attribute"] = c.amethyst,
    },

    -- Diagnostics: error red, warn yellow, info sky, hint teal, ok green.
    diag = {
      error = c.red,
      warn = c.yellow,
      info = c.sky,
      hint = c.teal,
      ok = c.green,
    },

    -- Diff: add green, change blue, delete red; backgrounds are the color
    -- blended 18% over bg0 (blend math shown for the docs):
    --   add_bg    = blend(green, bg0, 0.18) = #333839
    --   change_bg = blend(blue,  bg0, 0.18) = #30304d
    --   delete_bg = blend(red,   bg0, 0.18) = #482032
    diff = {
      add = c.green,
      change = c.blue,
      delete = c.red,
      add_bg = blend(c.green, c.bg0, 0.18),
      change_bg = blend(c.blue, c.bg0, 0.18),
      delete_bg = blend(c.red, c.bg0, 0.18),
    },

    -- Terminal ANSI 0..15, straight from the section 3 map. Applied to
    -- vim.g.terminal_color_* in phase 2.
    -- (0 bg2, 1 red, 2 green, 3 yellow, 4 blue, 5 orchid, 6 teal, 7 fg1,
    --  8 fg3, 9 maroon, 10 green, 11 peach, 12 sky, 13 pink, 14 sky, 15 fg0)
    term = {
      c.bg2, c.red, c.green, c.yellow,
      c.blue, c.orchid, c.teal, c.fg1,
      c.fg3, c.maroon, c.green, c.peach,
      c.sky, c.pink, c.sky, c.fg0,
    },
  }
end

return M
