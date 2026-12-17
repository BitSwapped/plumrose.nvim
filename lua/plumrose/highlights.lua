-- Builds the final highlight table from the group modules, then applies it.
-- Order of operations (spec section 4):
--   palette -> on_colors -> role map -> core groups -> plugin groups (phase 3)
--   -> styles -> on_highlights -> apply
local M = {}

-- Core group modules, in merge order. Later files may link to groups that
-- earlier files defined (links resolve dynamically at redraw, so a link to a
-- group defined later in the same pass is also fine).
local CORE = {
  "editor",
  "syntax",
  "treesitter",
  "semantic_tokens",
  "lsp",
  "terminal",
}

-- config.styles.<category> merges into these groups (attribute merge only;
-- fg/bg stay untouched unless the style table itself sets them). Categories
-- intentionally do not overlap. Semantic-token groups link to the treesitter
-- captures listed here, so they inherit the styles too.
local STYLE_TARGETS = {
  comments = {
    "Comment",
    "@comment",
    "@comment.documentation",
    "@string.documentation", -- docstrings render like comments
  },
  keywords = {
    "Keyword", "Statement", "Conditional", "Repeat", "Label", "Exception",
    "@keyword", "@keyword.conditional", "@keyword.conditional.ternary",
    "@keyword.repeat", "@keyword.return", "@keyword.exception",
    "@keyword.debug", "@keyword.operator", "@keyword.type",
    -- Not included: @keyword.import / @keyword.directive (preproc role) —
    -- they are not keyword-colored.
  },
  functions = {
    "Function",
    "@function", "@function.builtin", "@function.call",
    "@function.definition", "@function.macro",
  },
  variables = {
    "Identifier",
    "@variable", "@variable.builtin",
    "@variable.parameter", "@variable.parameter.builtin", "@variable.member",
    -- Not included: @property (its own quiet role), @constant (literal role).
  },
  strings = {
    "String", "Character",
    "@string", "@string.escape", "@string.regexp", "@string.special",
    "@string.special.symbol", "@string.special.url",
    "@character", "@character.special",
  },
}

-- Backgrounds cleared when config.transparent is set. Popups, statusline,
-- tabline, cursorline and selection keep their fills: UI chrome must stay
-- visible against the (unknown) terminal background.
local TRANSPARENT = {
  "Normal", "NormalNC", "NormalFloat", "FloatBorder", "FloatTitle",
  "SignColumn", "CursorLineSign", "FoldColumn", "CursorLineFold",
  "Folded", "WinBar", "WinBarNC", "MsgArea", "MsgSeparator", "WinSeparator",
}

-- Plugin integrations: { registry key, lazy spec name, lua module }.
-- The registry key is the module file in groups/plugins/ AND the toggle in
-- config.plugins (e.g. plugins = { gitsigns = false }). The lua module is
-- used to probe the runtimepath when lazy.nvim is not around.
local PLUGINS = {
  { "blink",            "blink.cmp",             "blink.cmp" },
  { "fzf",              "fzf-lua",               "fzf-lua" },
  { "gitsigns",         "gitsigns.nvim",         "gitsigns" },
  { "grug_far",         "grug-far.nvim",         "grug-far" },
  { "ibl",              "indent-blankline.nvim", "ibl" },
  { "lazy",             "lazy.nvim",             "lazy" },
  { "mason",            "mason.nvim",            "mason" },
  { "matchup",          "vim-matchup" }, -- vimscript plugin; no lua module to probe
  { "mini_files",       "mini.files",            "mini.files" },
  { "mini_icons",       "mini.icons",            "mini.icons" },
  { "mini_indentscope", "mini.indentscope",      "mini.indentscope" },
  { "mini_starter",     "mini.starter",          "mini.starter" },
  { "mini_surround",    "mini.surround",         "mini.surround" },
  { "mini_cursorword",  "mini.cursorword",       "mini.cursorword" },
  { "noice",            "noice.nvim",            "noice" },
  { "numb",             "numb.nvim",             "numb" },
  { "snacks",           "snacks.nvim",           "snacks" },
}

---Is the plugin installed? lazy.nvim knows every spec (loaded or not); for
---other setups probe the runtimepath for the plugin's lua module.
local function plugin_installed(entry)
  local name, module = entry[2], entry[3]
  local ok, lazy_config = pcall(require, "lazy.core.config")
  if ok and lazy_config.plugins and lazy_config.plugins[name] then
    return true
  end
  if not module then
    return false
  end
  local base = module:gsub("%.", "/")
  return #vim.api.nvim_get_runtime_file("lua/" .. base .. "/init.lua", false) > 0
      or #vim.api.nvim_get_runtime_file("lua/" .. base .. ".lua", false) > 0
end

---config.plugins gating: `plugins.<key> = false/true` overrides everything;
---otherwise `all = true` forces inclusion and `auto = true` (the default)
---includes only installed plugins.
local function plugin_enabled(entry, plugins)
  local override = plugins[entry[1]]
  if override ~= nil then
    return override
  end
  if plugins.all then
    return true
  end
  if plugins.auto == false then
    return false
  end
  return plugin_installed(entry)
end

---Merge every group module into one { group = attrs } table.
---`attrs` is a nvim_set_hl() attrs table; `{ link = "..." }` follows another
---group. Later modules can override earlier ones by using the same key.
function M.build(theme, colors, config)
  local groups = {}
  for _, name in ipairs(CORE) do
    for group, attrs in pairs(require("plumrose.groups." .. name).get(theme, colors, config)) do
      groups[group] = attrs
    end
  end

  -- Plugin integrations (phase 3). Registry in PLUGINS above; gating via
  -- config.plugins (auto = only installed plugins, all = force everything,
  -- <key> = false/true per plugin override).
  for _, entry in ipairs(PLUGINS) do
    if plugin_enabled(entry, config.plugins) then
      local mod = require("plumrose.groups.plugins." .. entry[1])
      for group, attrs in pairs(mod.get(theme, colors, config)) do
        groups[group] = attrs
      end
    end
  end

  M.apply_styles(groups, config.styles)

  -- dim_inactive: non-current windows sit on bg1 (:help NormalNC). Applied
  -- before transparent so transparent wins if both are set.
  if config.dim_inactive then
    groups.NormalNC = { fg = theme.ui.fg, bg = theme.ui.surface.panel }
  end
  if config.transparent then
    for _, name in ipairs(TRANSPARENT) do
      if groups[name] and not groups[name].link then
        groups[name].bg = nil
      end
    end
  end

  -- on_highlights: final user pass over the fully built table.
  config.on_highlights(groups, colors)

  return groups
end

---Merge config.styles.<category> attribute tables into their target groups.
---Direct in-place merge so a style can even override fg/bg if the user wants.
function M.apply_styles(groups, styles)
  styles = styles or {}
  for category, targets in pairs(STYLE_TARGETS) do
    local style = styles[category]
    if style then
      for _, group in ipairs(targets) do
        local attrs = groups[group]
        if attrs and not attrs.link then
          for key, value in pairs(style) do
            attrs[key] = value
          end
        end
      end
    end
  end
end

---Apply every group. :help nvim_set_hl() — `link`, `undercurl` and `sp` are
---just keys in the same attrs table, so one call covers both cases.
function M.apply(groups)
  for group, attrs in pairs(groups) do
    vim.api.nvim_set_hl(0, group, attrs)
  end
end

return M
