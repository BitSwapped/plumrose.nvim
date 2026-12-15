-- Palette: the single source of truth. Colors live here directly — no file
-- I/O and no JSON decoding at require or load time, so `require("plumrose")`
-- stays cheap and the plugin needs nothing but its own lua/ tree on the
-- runtime path. The oklch origins are kept as comments for the docs and the
-- future light variant.
local M = {}

local COLORS = {
  -- background / foreground ramps (dark plum)
  bg0 = "#1d171f", -- oklch(0.214 0.019 315)
  bg1 = "#26202a", -- oklch(0.254 0.021 315)
  bg2 = "#322a36", -- oklch(0.300 0.023 315)
  bg3 = "#403845", -- oklch(0.355 0.024 312)
  fg0 = "#f4e6f7", -- oklch(0.940 0.028 320)
  fg1 = "#d2c2d8", -- oklch(0.835 0.034 318)
  fg2 = "#ad9eb4", -- oklch(0.720 0.036 315)
  fg3 = "#8a7e91", -- oklch(0.610 0.032 313)

  -- accents
  rosewater = "#ffc4b8", -- oklch(0.870 0.070 31)
  pink = "#ff85c3", -- oklch(0.770 0.163 350)
  maroon = "#e1909b", -- oklch(0.738 0.099 11)
  red = "#fe5a6b", -- oklch(0.690 0.199 18)
  orchid = "#e67aff", -- oklch(0.750 0.210 320)
  violet = "#bca3f8", -- oklch(0.769 0.122 297)
  periwinkle = "#6599e6", -- oklch(0.680 0.128 258)
  blue = "#6eb8fa", -- oklch(0.760 0.121 247)
  sky = "#67e3ff", -- oklch(0.855 0.116 215)
  teal = "#29cdbe", -- oklch(0.767 0.128 185)
  seafoam = "#59ba98", -- oklch(0.720 0.105 168)
  green = "#8adf8d", -- oklch(0.829 0.140 145)
  yellow = "#f0d56d", -- oklch(0.875 0.128 95)
  peach = "#f7a55f", -- oklch(0.790 0.130 60)
  amethyst = "#8d85ed", -- oklch(0.670 0.150 285)
  sage = "#90b97f", -- oklch(0.741 0.092 137)
  gold = "#ccbc8b", -- oklch(0.797 0.068 93)
  clay = "#c58c69", -- oklch(0.688 0.085 52)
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
---Channel-wise sRGB mix, e.g. blend("#e979fb", "#1d171f", 0.28) = "#56325d".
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
