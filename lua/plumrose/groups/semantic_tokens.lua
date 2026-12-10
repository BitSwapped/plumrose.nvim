-- LSP semantic tokens (:help lsp-semantic-highlight). Neovim maps the LSP
-- token type T to the "@lsp.type.T" highlight group, and a modifier M on a
-- type T to "@lsp.typemod.T.M". Every group links to the treesitter capture
-- of the same role so both systems render identically; when no LSP is
-- running these groups are inert.
local M = {}

function M.get(t, _c, _config)
  local _ = t -- colors come through the treesitter links, not directly here
  return {
    -- Types
    ["@lsp.type.class"] = { link = "@type" },
    ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.interface"] = { link = "@type" },
    ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.type"] = { link = "@type" },
    ["@lsp.type.typeParameter"] = { link = "@variable.parameter" }, -- generics

    -- Variables / parameters / members
    ["@lsp.type.variable"] = { link = "@variable" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.enumMember"] = { link = "@constant" }, -- enum members read as literals

    -- Functions
    ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.method"] = { link = "@function" }, -- methods are blue too (role map)
    ["@lsp.type.macro"] = { link = "@function.macro" }, -- violet, like #define
    ["@lsp.type.decorator"] = { link = "@attribute" }, -- violet, like attributes

    -- Namespaces
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.module"] = { link = "@module" },

    -- Literals / keywords / comments / operators
    ["@lsp.type.string"] = { link = "@string" },
    ["@lsp.type.number"] = { link = "@number" },
    ["@lsp.type.keyword"] = { link = "@keyword" },
    ["@lsp.type.comment"] = { link = "@comment" },
    ["@lsp.type.operator"] = { link = "@operator" },
    ["@lsp.type.event"] = { link = "@type" },
    ["@lsp.type.modifier"] = { link = "@keyword" },

    -- typemods: the distinctions that actually matter per language server.
    -- defaultLibrary => builtin sky; readonly => constant peach.
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.macro.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" }, -- rosewater
    ["@lsp.typemod.variable.readonly"] = { link = "@constant" },
    ["@lsp.typemod.property.readonly"] = { link = "@property" },
    ["@lsp.typemod.parameter.declaration"] = { link = "@variable.parameter" },
  }
end

return M
