-- Treesitter captures with the 0.10 capture names
-- (:help treesitter-highlight-groups). Highlight groups are literally the
-- capture name prefixed with "@"; nvim_set_hl() accepts them as-is.
local M = {}

function M.get(t, _c, _config)
  local s = t.syn

  return {
    -- Variables: plain fg0 (design rule: never read as functions).
    -- Builtins and parameters use rose; builtins stay upright.
    ["@variable"] = { fg = s.variable },
    ["@variable.builtin"] = { fg = s["variable.builtin"] },
    ["@variable.parameter"] = { fg = s.parameter, italic = true },
    ["@variable.parameter.builtin"] = { fg = s.parameter, italic = true },
    ["@variable.member"] = { fg = s.property },

    -- Constants / modules
    ["@constant"] = { fg = s.constant },
    ["@constant.builtin"] = { fg = s.constant },
    ["@constant.macro"] = { fg = s.preproc },
    ["@module"] = { fg = s.module },
    ["@module.builtin"] = { fg = s.module },

    -- Strings
    ["@string"] = { fg = s.string },
    ["@string.documentation"] = { fg = s.comment }, -- docstrings styled like comments
    ["@string.escape"] = { fg = s["string.escape"] },
    ["@string.regexp"] = { fg = s.special },
    ["@string.special"] = { fg = s.special },
    ["@string.special.symbol"] = { fg = s.property },
    ["@string.special.url"] = { fg = t.diag.info, underline = true },
    ["@character"] = { fg = s.string },
    ["@character.special"] = { fg = s.special },
    ["@boolean"] = { fg = s.boolean },
    ["@number"] = { fg = s.number },
    ["@number.float"] = { fg = s.number },

    -- Types
    ["@type"] = { fg = s.type },
    ["@type.builtin"] = { fg = s.type },
    ["@type.definition"] = { fg = s.type, italic = true },
    ["@type.qualifier"] = { fg = s.storage }, -- static/final read as storage

    -- Functions use cornflower; builtins use teal.
    ["@function"] = { fg = s.func },
    ["@function.builtin"] = { fg = s.builtin },
    ["@function.call"] = { fg = s.func },
    ["@function.definition"] = { fg = s.func },
    ["@function.macro"] = { fg = s.preproc },

    -- Keywords use iris; return/exception/debug use pink.
    ["@keyword"] = { fg = s.keyword },
    ["@keyword.conditional"] = { fg = s.keyword },
    ["@keyword.conditional.ternary"] = { fg = s.keyword },
    ["@keyword.repeat"] = { fg = s.keyword },
    ["@keyword.return"] = { fg = s["keyword.return"] },
    ["@keyword.exception"] = { fg = s.exception },
    ["@keyword.debug"] = { fg = s.exception }, -- `debugger` statements
    ["@keyword.import"] = { fg = s.preproc }, -- import/require
    ["@keyword.operator"] = { fg = s.keyword }, -- and/or/not
    -- struct/interface/typedef share this capture; italic comes from
    -- config.styles.keywords like the rest of the keyword family.
    ["@keyword.type"] = { fg = s.storage },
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
    ["@comment.error"] = { fg = t.diag.error, bold = true },
    ["@comment.warning"] = { fg = t.diag.warn, bold = true },
    ["@comment.note"] = { fg = t.diag.info, bold = true },
    ["@comment.todo"] = { fg = t.diag.warn, bold = true },

    -- Markup / markdown / vimdoc. Capture names verified against the 0.10
    -- runtime queries (markdown uses @markup.heading.1-6, @markup.strong,
    -- raw.block, quote, list.checked/unchecked; pipe-table cells capture the
    -- generic @markup.heading, so it stays quiet to avoid orange tables).
    ["@markup.heading"] = { fg = t.ui.fg_alt, bold = true },
    ["@markup.heading.1"] = { fg = t.ui.accent, bold = true },
    ["@markup.heading.2"] = { fg = s.exception, bold = true },
    ["@markup.heading.3"] = { fg = s.preproc, bold = true },
    ["@markup.heading.4"] = { fg = s.func, bold = true },
    ["@markup.heading.5"] = { fg = t.diag.hint, bold = true },
    ["@markup.heading.6"] = { fg = t.diag.info, bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.bold"] = { bold = true },
    ["@markup.strong"] = { bold = true }, -- markdown **strong** uses this one
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.link"] = { fg = s.preproc },
    ["@markup.link.label"] = { fg = s.preproc },
    ["@markup.link.url"] = { fg = t.diag.info, underline = true },
    ["@markup.raw"] = { fg = t.ui.fg_alt },
    ["@markup.raw.block"] = { fg = t.ui.fg_alt }, -- fenced / indented code
    ["@markup.quote"] = { fg = t.ui.fg_dim, italic = true },
    ["@markup.list"] = { fg = s.punctuation },
    ["@markup.list.checked"] = { fg = t.diag.ok },
    ["@markup.list.unchecked"] = { fg = t.ui.fg_dim },
    ["@label"] = { fg = s["variable.builtin"] }, -- goto labels, vimdoc text

    -- Tags (HTML/XML): tag pink, attribute lilac.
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
