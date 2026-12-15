-- Palette: the single source of truth. Colors live here directly — no file
-- I/O and no JSON decoding at require or load time, so `require("plumrose")`
-- stays cheap and the plugin needs nothing but its own lua/ tree on the
-- runtime path. The oklch origins are kept as comments for the docs and the
-- future light variant.
local M = {}

local COLORS = {
  -- background / foreground ramps (deep plum)
  bg0 = "#1f1523", -- oklch(0.214 0.032 315)
  bg1 = "#291e2e", -- oklch(0.254 0.034 315)
  bg2 = "#35283b", -- oklch(0.300 0.037 315)
  bg3 = "#43364b", -- oklch(0.355 0.039 312)
  fg0 = "#f8e3fc", -- oklch(0.940 0.040 320)
  fg1 = "#d6c0de", -- oklch(0.835 0.048 318)
  fg2 = "#b09cb9", -- oklch(0.720 0.047 315)
  fg3 = "#8c7c96", -- oklch(0.610 0.042 313)

  -- warm accents
  rosewater = "#ffc4b9", -- oklch(0.870 0.070 31)
  pink = "#ff85c3", -- oklch(0.770 0.162 350)
  red = "#fe5a6b", -- oklch(0.690 0.199 18)

  -- purple family (the theme's identity)
  orchid = "#e67aff", -- oklch(0.750 0.210 320)
  violet = "#bca3f8", -- oklch(0.769 0.122 297)
  amethyst = "#8d85ed", -- oklch(0.670 0.150 285)

  -- cool accents
  blue = "#6eb8fa", -- oklch(0.760 0.121 247)
  sky = "#67e3ff", -- oklch(0.855 0.116 215)
  teal = "#29cdbe", -- oklch(0.767 0.128 185)
  green = "#8adf8d", -- oklch(0.829 0.140 145)

  -- warm literals
  yellow = "#f0d56d", -- oklch(0.875 0.128 95)
  peach = "#f7a55f", -- oklch(0.790 0.130 60)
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
---Channel-wise sRGB mix, e.g. blend("#e67aff", "#1f1523", 0.28) = "#573161".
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
