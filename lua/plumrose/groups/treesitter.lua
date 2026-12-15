-- Treesitter captures with the 0.10 capture names
-- (:help treesitter-highlight-groups). Highlight groups are literally the
-- capture name prefixed with "@"; nvim_set_hl() accepts them as-is.
local M = {}

function M.get(t, c, _config)
  local s = t.syn

  return {
    -- Variables: plain fg0 (design rule: never read as functions).
    -- Builtins (self, this) are rosewater italic to stand apart.
    ["@variable"] = { fg = s.variable },
    ["@variable.builtin"] = { fg = s["variable.builtin"], italic = true },
    ["@variable.parameter"] = { fg = s.parameter, italic = true },
    ["@variable.parameter.builtin"] = { fg = s.parameter, italic = true },
    ["@variable.member"] = { fg = s.property },

    -- Constants / modules
    ["@constant"] = { fg = s.constant },
    ["@constant.builtin"] = { fg = s.constant, bold = true },
    ["@constant.macro"] = { fg = s.preproc },
    ["@module"] = { fg = s.module, italic = true },
    ["@module.builtin"] = { fg = s.module, italic = true },

    -- Strings
    ["@string"] = { fg = s.string },
    ["@string.documentation"] = { fg = s.comment }, -- docstrings styled like comments
    ["@string.escape"] = { fg = s["string.escape"] },
    ["@string.regexp"] = { fg = s.special },
    ["@string.special"] = { fg = s.special },
    ["@string.special.symbol"] = { fg = s.property },
    ["@string.special.url"] = { fg = c.sky, underline = true },
    ["@character"] = { fg = s.string },
    ["@character.special"] = { fg = s.special },
    ["@boolean"] = { fg = s.boolean },
    ["@number"] = { fg = s.number },
    ["@number.float"] = { fg = s.number },

    -- Types
    ["@type"] = { fg = s.type },
    ["@type.builtin"] = { fg = s.type, italic = true },
    ["@type.definition"] = { fg = s.type },
    ["@type.qualifier"] = { fg = s.storage }, -- static/final read as storage

    -- Functions: blue; builtins sky.
    ["@function"] = { fg = s.func },
    ["@function.builtin"] = { fg = s.builtin },
    ["@function.call"] = { fg = s.func },
    ["@function.definition"] = { fg = s.func },
    ["@function.macro"] = { fg = s.preproc },

    -- Keywords: orchid; return/exception pink.
    ["@keyword"] = { fg = s.keyword },
    ["@keyword.conditional"] = { fg = s.keyword },
    ["@keyword.conditional.ternary"] = { fg = s.keyword },
    ["@keyword.repeat"] = { fg = s.keyword },
    ["@keyword.return"] = { fg = s["keyword.return"] },
    ["@keyword.exception"] = { fg = s.exception },
    ["@keyword.debug"] = { fg = s.exception }, -- `debugger` statements
    ["@keyword.import"] = { fg = s.preproc }, -- import/require
    ["@keyword.operator"] = { fg = s.keyword }, -- and/or/not
    ["@keyword.type"] = { fg = s.storage }, -- struct/interface
    ["@keyword.directive"] = { fg = s.preproc }, -- #include, #ifdef
    ["@keyword.directive.conditional"] = { fg = s.preproc },

    -- Attributes / properties
    ["@attribute"] = { fg = s.attribute },
    ["@attribute.builtin"] = { fg = s.attribute },
    ["@property"] = { fg = s.property },

    -- Operators and punctuation stay quiet: color is rationed.
    ["@operator"] = { fg = s.operator },
    ["@punctuation.bracket"] = { fg = s.punctuation },
    ["@punctuation.delimiter"] = { fg = s.punctuation },
    ["@punctuation.special"] = { fg = s.punctuation },

    -- Comments: no baked italic — config.styles.comments governs them now.
    ["@comment"] = { fg = s.comment },
    ["@comment.documentation"] = { fg = s.comment },
    ["@comment.error"] = { fg = c.red, bold = true },
    ["@comment.warning"] = { fg = c.yellow, bold = true },
    ["@comment.note"] = { fg = c.sky, bold = true },
    ["@comment.todo"] = { fg = c.yellow, bold = true },

    -- Markup / markdown / vimdoc. Capture names verified against the 0.10
    -- runtime queries (markdown uses @markup.heading.1-6, @markup.strong,
    -- raw.block, quote, list.checked/unchecked; pipe-table cells capture the
    -- generic @markup.heading, so it stays quiet to avoid orange tables).
    ["@markup.heading"] = { fg = t.ui.fg_alt, bold = true },
    ["@markup.heading.1"] = { fg = c.orchid, bold = true },
    ["@markup.heading.2"] = { fg = c.pink, bold = true },
    ["@markup.heading.3"] = { fg = c.violet, bold = true },
    ["@markup.heading.4"] = { fg = c.blue, bold = true },
    ["@markup.heading.5"] = { fg = c.teal, bold = true },
    ["@markup.heading.6"] = { fg = c.sky, bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.bold"] = { bold = true },
    ["@markup.strong"] = { bold = true }, -- markdown **strong** uses this one
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.link"] = { fg = c.violet },
    ["@markup.link.label"] = { fg = c.violet },
    ["@markup.link.url"] = { fg = c.sky, underline = true },
    ["@markup.raw"] = { fg = t.ui.fg_alt },
    ["@markup.raw.block"] = { fg = t.ui.fg_alt }, -- fenced / indented code
    ["@markup.quote"] = { fg = t.ui.fg_dim, italic = true },
    ["@markup.list"] = { fg = s.punctuation },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = t.ui.fg_dim },
    ["@label"] = { fg = s["variable.builtin"] }, -- goto labels, vimdoc text

    -- Tags (HTML/XML): tag pink, attribute violet.
    ["@tag"] = { fg = s.tag },
    ["@tag.attribute"] = { fg = s["tag.attribute"] },
    ["@tag.delimiter"] = { fg = s.punctuation },

    -- Diff captures
    ["@diff.plus"] = { fg = t.diff.add },
    ["@diff.minus"] = { fg = t.diff.delete },
    ["@diff.delta"] = { fg = t.diff.change },
  }
end

return M
