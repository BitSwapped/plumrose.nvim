-- mini.icons. Ported from the reference plugin module to plumrose accents:
-- purple = orchid, blue = blue, azure = sky (the lighter blue), gold =
-- yellow, amber = peach, jade = green, crimson = red.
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
