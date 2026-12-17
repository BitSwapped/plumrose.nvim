-- Classic Vim syntax groups (:help group-name). Treesitter captures override
-- these when TS highlighting is active; they still cover TS-less filetypes
-- and plugins that target the classic groups.
local M = {}

function M.get(t, _c, _config)
  local s = t.syn

  return {
    -- No baked italic: config.styles.comments governs comment styling
    -- (merged in highlights.build after the group modules run).
    Comment = { fg = s.comment },

    -- Variables use fg0; functions use cornflower so they remain distinct.
    Identifier = { fg = s.variable },
    Function = { fg = s.func },

    -- Keyword family uses iris; return/exception pop pink.
    Keyword = { fg = s.keyword },
    Statement = { fg = s.keyword },
    Conditional = { fg = s.keyword },
    Repeat = { fg = s.keyword },
    Label = { fg = s.keyword },
    Exception = { fg = s.exception },
    Operator = { fg = s.operator },

    -- Preprocessor-ish things use lilac (matches @keyword.import in TS).
    PreProc = { fg = s.preproc },
    Include = { fg = s.preproc },
    Define = { fg = s.preproc },
    Macro = { fg = s.preproc },
    PreCondit = { fg = s.preproc },

    -- Types/constants use gold; storage modifiers (local/const/static) lilac.
    Type = { fg = s.type },
    StorageClass = { fg = s.storage },
    Structure = { fg = s.storage },
    Typedef = { fg = s.type, italic = true },

    -- Literals peach.
    String = { fg = s.string },
    Character = { fg = s.string },
    Number = { fg = s.number },
    Boolean = { fg = s.boolean },
    Float = { fg = s.number },
    Constant = { fg = s.constant },

    Special = { fg = s.special },
    SpecialChar = { fg = s["string.escape"] },
    Tag = { fg = s.tag },
    Delimiter = { fg = s.punctuation },
    SpecialComment = { fg = s.comment },
    Debug = { fg = s.special },

    Underlined = { fg = s.preproc, underline = true },
    Ignore = { fg = t.ui.fg_gutter },
    Error = { fg = t.diag.error },
    Todo = { fg = t.diag.warn, bold = true },

    -- Help files (:help). Group names verified against
    -- $VIMRUNTIME/syntax/help.vim in 0.10; the table at the bottom of help
    -- pages (helpConstant etc.) links into the classic groups above via
    -- the default `hi def link`s, so only the distinctive ones are set here.
    helpHyperTextJump = { fg = s.keyword }, -- |tag| links are the signature color
    helpHyperTextEntry = { fg = s.preproc }, -- *target* definitions
    helpHeadline = { fg = s.keyword, bold = true },
    helpHeader = { fg = t.ui.fg_alt },
    helpSectionDelim = { fg = t.ui.fg_gutter },
    helpOption = { fg = s["variable.builtin"] }, -- 'options' read as builtins
    helpCommand = { fg = s.string }, -- `code` reads as a literal
    helpExample = { fg = t.ui.fg_alt },
    helpSpecial = { fg = s.special }, -- {arg} <key> [range]
    helpNote = { fg = t.diag.info, bold = true },
    helpWarning = { fg = t.diag.warn, bold = true },
    helpDeprecated = { fg = t.ui.fg_dim, strikethrough = true },
    helpURL = { fg = t.diag.info, underline = true },
    helpVim = { fg = s.keyword, bold = true },
    helpGraphic = { fg = t.ui.fg_dim },
    helpIgnore = { fg = t.ui.fg_gutter }, -- concealed |, *, `
    helpBar = { fg = t.ui.fg_gutter },
    helpBacktick = { fg = t.ui.fg_gutter },
    helpStar = { fg = t.ui.fg_gutter },
    helpTodo = { fg = t.diag.warn, bold = true },
    helpError = { fg = t.diag.error },
  }
end

return M
