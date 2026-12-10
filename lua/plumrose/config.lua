-- Config defaults + merge logic. setup() only builds this table; it never
-- touches highlights (that happens in load(), triggered by :colorscheme).
local M = {}

-- Mirror of the documented options (see the Tokyonight-modeled spec).
M.defaults = {
  transparent = false,    -- no background fills (wired up in phase 2)
  terminal_colors = true, -- set vim.g.terminal_color_0..15 (phase 2)
  dim_inactive = false,   -- NormalNC uses bg1 (phase 2)
  styles = {              -- any nvim_set_hl() attribute table; applied in phase 2
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    strings = {},
  },
  on_colors = function(colors) end,                 -- mutate palette before groups are built
  on_highlights = function(highlights, colors) end, -- mutate groups after build
  -- Plugin integrations (groups/plugins/*.lua):
  --   auto = include a module only when its plugin is installed
  --         (detected via lazy.nvim's spec table, so lazy-loaded plugins
  --         count, or via the runtimepath otherwise);
  --   all  = include every module regardless of installation;
  --   <name> = false / true force-disables / force-enables one module,
  --         overriding auto and all (e.g. gitsigns = false).
  -- Module keys: blink, fzf, gitsigns, grug_far, ibl, lazy, mason, matchup,
  -- mini_files, mini_icons, mini_indentscope, mini_starter, mini_surround,
  -- mini_cursorword, noice, numb, snacks.
  plugins = { auto = true, all = false },
}

---Deep-merge user opts over the defaults, so partial tables work:
---`setup({ styles = { comments = {} } })` un-italics comments but keeps the
---other defaults intact. :help vim.tbl_deep_extend()
---Exception: `styles.<category>` REPLACES the default table instead of
---merging — deep extend cannot remove keys, so an empty `{}` could never
---disable the default italic. Whatever table you pass is the style.
function M.build(opts)
  opts = opts or {}
  local config = vim.tbl_deep_extend("force", M.defaults, opts)
  if opts.styles then
    for category, style in pairs(opts.styles) do
      config.styles[category] = style
    end
  end
  return config
end

return M
