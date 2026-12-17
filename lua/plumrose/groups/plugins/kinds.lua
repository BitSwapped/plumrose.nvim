-- Shared completion-item kind colors (LSP CompletionItemKind vocabulary).
-- One map so blink.cmp, noice and any other kind-based UI render with the
-- same color vocabulary instead of drifting apart.
-- This is a helper module, not a group module: it is not in the plugin
-- registry in highlights.lua and defines no highlight groups by itself.
local M = {}

---kind -> color, expressed in plumrose roles.
function M.colors(t)
  local s = t.syn
  return {
    Text = t.ui.fg,
    Method = s.func,
    Function = s.func,
    Constructor = s.builtin,
    Field = s.property,
    Variable = s.variable,
    Class = s.type,
    Interface = s.module,
    Module = s.module,
    Property = s.property,
    Unit = s.number,
    Value = s.string,
    Enum = s.type,
    Keyword = s.keyword,
    Snippet = s.special,
    Color = s["variable.builtin"], -- rose
    File = s.module,
    Reference = s.property,
    Folder = s.module,
    EnumMember = s.constant,
    Constant = s.constant,
    Struct = s.type,
    Event = s.attribute, -- lilac, like preproc-ish declarations
    Operator = s.operator,
    TypeParameter = s.parameter,
  }
end

---Build `{ [prefix .. kind] = { fg = color } }` for a kind UI.
---E.g. `K.groups("BlinkCmpKind", theme)` -> BlinkCmpKindFunction = cornflower, ...
function M.groups(prefix, t)
  local groups = {}
  for kind, color in pairs(M.colors(t)) do
    groups[prefix .. kind] = { fg = color }
  end
  return groups
end

return M
