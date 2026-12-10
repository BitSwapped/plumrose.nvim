-- plumrose.nvim — entry point.
-- The top level stays cheap on purpose: no requires, no file reads. lazy.nvim
-- may `require("plumrose")` (e.g. to run `opts`/`config`) before the colorscheme
-- is ever loaded; everything that costs time happens inside load().
local M = {}

local user_config ---@type table?

---Merge user options into the config. Call before `:colorscheme plumrose`.
---Only merges — has no effect on highlights by itself (Tokyonight rule).
function M.setup(opts)
  user_config = require("plumrose.config").build(opts)
  return user_config
end

---Current config; defaults if setup() was never called.
function M.config()
  if not user_config then
    user_config = require("plumrose.config").build({})
  end
  return user_config
end

---Apply the colorscheme. Safe to call repeatedly (hi clear + re-apply).
function M.load()
  local config = M.config()

  -- Order of operations (spec section 4):
  --   palette -> on_colors -> role map -> groups -> styles ->
  --   on_highlights -> apply -> terminal colors
  local palette = require("plumrose.palette")
  local colors = palette.load()
  -- on_colors: mutate the palette before the role map is derived from it.
  config.on_colors(colors)
  local theme = require("plumrose.theme").get(colors)
  local highlights = require("plumrose.highlights").build(theme, colors, config)

  -- :help :hi-clear — wipe inherited groups from any previous scheme.
  vim.cmd("hi clear")
  -- :help :syn-reset — restores syntax option defaults; only valid when
  -- `:syntax on` has actually been run (it sets the syntax_on variable).
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  -- Set 'background' before the groups are applied, otherwise Neovim may
  -- re-initialize default highlights on top of ours. :help 'background'
  vim.o.background = "dark"
  vim.g.colors_name = "plumrose"

  require("plumrose.highlights").apply(highlights)

  -- ANSI 0..15 for :terminal (:help terminal_color_0). Globals must be set
  -- before the terminal buffer opens; they persist across colorschemes, so
  -- a later scheme that does not set them still leaves ours in place.
  if config.terminal_colors then
    for i, hex in ipairs(theme.term) do
      vim.g["terminal_color_" .. (i - 1)] = hex
    end
  end
end

return M
