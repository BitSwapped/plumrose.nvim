-- Palette: the single source of truth. Colors live here directly — no file
-- I/O and no JSON decoding at require or load time, so `require("plumrose")`
-- stays cheap and the plugin needs nothing but its own lua/ tree on the
-- runtime path.
local M = {}

local COLORS = {
  -- background / foreground ramps
  bg0 = "#1e0e19",
  bg1 = "#251120",
  bg2 = "#31172a",
  bg3 = "#45223d",
  fg0 = "#ede0eb",
  fg1 = "#cfbecd",
  fg2 = "#af9aac",
  fg3 = "#9b7f94",

  -- accents
  iris = "#cd8ff9",
  cornflower = "#82b4fe",
  mist = "#87d9ed",
  teal = "#0ad3c0",
  mint = "#81e886",
  gold = "#fbc24e",
  peach = "#ffa666",
  rose = "#ffa8a0",
  pink = "#ff77a2",
  red = "#fe4a5b",
  lilac = "#ad9eff",
  orchid = "#e573ff",

  -- Diff surfaces
  diff_add = "#2c2d28",
  diff_change = "#2c2539",
  diff_delete = "#3d1622",
}

---Flat color table for highlight building: name -> "#hex".
---Fresh copy on every call so on_colors mutations never leak between loads.
function M.load()
  return vim.deepcopy(COLORS)
end

-- ---------------------------------------------------------------------------
-- Color math
-- ---------------------------------------------------------------------------

local function hex_to_rgb(hex)
  local h = hex:gsub("^#", "")
  return tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)
end

---Blend `fg` over `bg`; `alpha` is the weight of `fg` (0 = bg, 1 = fg).
function M.blend(fg, bg, alpha)
  local fr, fgc, fb = hex_to_rgb(fg)
  local br, bgc, bb = hex_to_rgb(bg)
  local mix = function(a, b)
    return math.floor(b + alpha * (a - b) + 0.5)
  end
  return string.format("#%02x%02x%02x", mix(fr, br), mix(fgc, bgc), mix(fb, bb))
end

---Darken `hex` by blending `amount` (0..1) of black over it.
function M.darken(hex, amount)
  return M.blend("#000000", hex, amount)
end

---Lighten `hex` by blending `amount` (0..1) of white over it.
function M.lighten(hex, amount)
  return M.blend("#ffffff", hex, amount)
end

return M
