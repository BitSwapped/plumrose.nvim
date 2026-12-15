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
  fg1 = "#d8bce0", -- oklch(0.830 0.058 318)
  fg2 = "#b29bbc", -- oklch(0.720 0.054 315)
  fg3 = "#8e7b99", -- oklch(0.610 0.050 313)

  -- accents
  rosewater = "#ffc3b7", -- oklch(0.870 0.074 31)
  pink = "#ff85c3", -- oklch(0.770 0.163 350)
  maroon = "#e1909b", -- oklch(0.738 0.099 11)
  red = "#fe5a6b", -- oklch(0.690 0.199 18)
  orchid = "#e67aff", -- oklch(0.750 0.210 320)
  violet = "#bca3f8", -- oklch(0.769 0.122 297)
  blue = "#6eb8fa", -- oklch(0.760 0.121 247)
  sky = "#67e3ff", -- oklch(0.855 0.116 215)
  teal = "#29cdbe", -- oklch(0.767 0.128 185)
  green = "#8adf8d", -- oklch(0.829 0.140 145)
  yellow = "#f0d56d", -- oklch(0.875 0.128 95)
  peach = "#f7a55f", -- oklch(0.790 0.130 60)
  sage = "#90b97f", -- oklch(0.741 0.092 137)
  gold = "#ccbc8b", -- oklch(0.797 0.068 93)
  clay = "#c58c69", -- oklch(0.688 0.085 52)
  dustyblue = "#5e9fd2", -- oklch(0.679 0.101 244)
  eucalyptus = "#66afac", -- oklch(0.706 0.074 192)
  heather = "#9589d4", -- oklch(0.671 0.110 290)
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
