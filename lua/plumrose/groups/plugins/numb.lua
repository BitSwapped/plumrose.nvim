-- numb.nvim. Single group (lua/numb/init.lua: NumbRange, default-linked to
-- Visual): the peeked line range when typing :12 etc.
local M = {}

function M.get(_t, _c, _config)
  return {
    NumbRange = { link = "Visual" },
  }
end

return M
