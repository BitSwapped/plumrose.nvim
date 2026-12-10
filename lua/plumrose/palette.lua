-- Palette: the single source of truth. Colors live here directly — no file
-- I/O and no JSON decoding at require or load time, so `require("plumrose")`
-- stays cheap and the plugin needs nothing but its own lua/ tree on the
-- runtime path. The oklch origins are kept as comments for the docs and the
-- future light variant.
local M = {}

local COLORS = {
  -- background / foreground ramps (dark plum)
  bg0 = "#201326", -- oklch(0.214 0.041 315)
  bg1 = "#2a1c31", -- oklch(0.254 0.043 314)
  bg2 = "#36273d", -- oklch(0.300 0.044 315)
  bg3 = "#44354d", -- oklch(0.355 0.045 312)
  fg0 = "#f9e2fe", -- oklch(0.940 0.045 320)
  fg1 = "#ceb2d7", -- oklch(0.799 0.060 318)
  fg2 = "#9f88aa", -- oklch(0.659 0.056 315)
  fg3 = "#766481", -- oklch(0.531 0.049 313)

  -- accents
  rosewater = "#fecdc8", -- oklch(0.890 0.056 25)
  pink = "#ff85c3", -- oklch(0.770 0.163 350)
  maroon = "#ef758c", -- oklch(0.710 0.151 10)
  red = "#fe5a6b", -- oklch(0.690 0.199 18)
  orchid = "#e979fb", -- oklch(0.750 0.209 322)
  violet = "#b3a6fc", -- oklch(0.769 0.122 290)
  blue = "#7bb4fd", -- oklch(0.760 0.121 255)
  sky = "#5edaf6", -- oklch(0.829 0.116 215)
  teal = "#37d5c5", -- oklch(0.791 0.128 185)
  green = "#8adf8d", -- oklch(0.829 0.140 145)
  yellow = "#efd36b", -- oklch(0.870 0.128 95)
  peach = "#feac65", -- oklch(0.810 0.130 60)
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
---Channel-wise sRGB mix, e.g. blend("#e979fb", "#201326", 0.28) = "#583062".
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
