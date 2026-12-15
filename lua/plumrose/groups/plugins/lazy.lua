-- lazy.nvim plugin manager UI. Group family verified against
-- lua/lazy/view/colors.lua: Lazy<key> for every entry of its colors table.
local M = {}

function M.get(t, _c, _config)
  local ui, s, d = t.ui, t.syn, t.diag

  return {
    -- Header / title
    LazyH1 = { fg = ui.accent, bg = ui.bg_selection, bold = true }, -- home button
    LazyH2 = { fg = ui.fg, bold = true }, -- section titles

    -- Chrome
    LazyNormal = { link = "NormalFloat" },
    LazyButton = { fg = ui.fg_alt, bg = ui.surface.panel },
    LazyButtonActive = { fg = ui.accent, bg = ui.bg_selection, bold = true },

    -- Text / provenance
    LazyComment = { fg = ui.fg_gutter },
    LazyCommit = { fg = s["variable.builtin"] }, -- commit ref, rosewater
    LazyCommitIssue = { fg = s.number },
    LazyCommitType = { fg = ui.accent },
    LazyCommitScope = { fg = ui.fg_dim, italic = true },
    LazyDir = { fg = s.module },
    LazyUrl = { fg = s.builtin, underline = true },

    -- Specs
    LazyDimmed = { fg = ui.fg_gutter },
    LazyProp = { fg = ui.fg_gutter },
    LazyValue = { fg = s.string },
    LazySpecial = { fg = s.special },
    LazyNoCond = { fg = d.warn }, -- skipped via cond()
    LazyLocal = { fg = s.constant },

    -- Why-is-it-loaded reasons
    LazyReasonRuntime = { fg = s.preproc },
    LazyReasonPlugin = { fg = s.special },
    LazyReasonEvent = { fg = s.constant },
    LazyReasonKeys = { fg = s.keyword },
    LazyReasonStart = { fg = s.property },
    LazyReasonSource = { fg = s.string },
    LazyReasonFt = { fg = s.string },
    LazyReasonCmd = { fg = s.operator },
    LazyReasonImport = { fg = s.variable },
    LazyReasonRequire = { fg = s.parameter },

    -- Progress / tasks
    LazyProgressDone = { fg = d.ok },
    LazyProgressTodo = { fg = ui.fg_gutter },
    LazyTaskOutput = { fg = ui.fg_dim },
    LazyError = { fg = d.error },
    LazyWarning = { fg = d.warn },
    LazyInfo = { fg = d.info },
  }
end

return M
