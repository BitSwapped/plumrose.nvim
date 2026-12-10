-- mini.starter. Group list from lua/mini/starter.lua (H.create_default_hl),
-- including the newer MiniStarterInactive.
local M = {}

function M.get(t, c, _config)
  local ui, s = t.ui, t.syn

  return {
    MiniStarterHeader = { fg = c.orchid, bold = true },
    MiniStarterFooter = { fg = c.violet, italic = true },
    MiniStarterSection = { fg = ui.accent, bold = true },
    MiniStarterItem = { fg = ui.fg_alt },
    MiniStarterItemBullet = { fg = ui.fg_gutter },
    MiniStarterItemPrefix = { fg = s.special }, -- unique key shortcut, pink
    MiniStarterQuery = { fg = s.string, bold = true },
    MiniStarterCurrent = { fg = ui.fg, bold = true },
    MiniStarterInactive = { fg = ui.fg_gutter },
  }
end

return M
