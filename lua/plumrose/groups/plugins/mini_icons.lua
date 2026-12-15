-- mini.icons. Ported from the reference plugin module to plumrose accents:
-- one palette accent per icon family (orchid, blue, sky, teal, green, yellow,
-- peach, red) so filetypes stay distinguishable without leaving the palette.
local M = {}

function M.get(_t, c, _config)
  return {
    MiniIconsGrey = { fg = c.fg3 },
    MiniIconsPurple = { fg = c.orchid },
    MiniIconsBlue = { fg = c.blue },
    MiniIconsAzure = { fg = c.sky },
    MiniIconsCyan = { fg = c.teal },
    MiniIconsGreen = { fg = c.green },
    MiniIconsYellow = { fg = c.yellow },
    MiniIconsOrange = { fg = c.peach },
    MiniIconsRed = { fg = c.red },
  }
end

return M
