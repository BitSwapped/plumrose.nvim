-- mini.icons. Ported from the reference plugin module to plumrose accents:
-- one palette accent per icon family (orchid, cornflower, mist, teal, mint, gold,
-- peach, red) so filetypes stay distinguishable without leaving the palette.
local M = {}

function M.get(_t, c, _config)
  return {
    MiniIconsGrey = { fg = c.fg3 },
    MiniIconsPurple = { fg = c.orchid },
    MiniIconsBlue = { fg = c.cornflower },
    MiniIconsAzure = { fg = c.mist },
    MiniIconsCyan = { fg = c.teal },
    MiniIconsGreen = { fg = c.mint },
    MiniIconsYellow = { fg = c.gold },
    MiniIconsOrange = { fg = c.peach },
    MiniIconsRed = { fg = c.red },
  }
end

return M
