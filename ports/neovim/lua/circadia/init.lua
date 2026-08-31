-- Circadia for Neovim
-- Perceptually uniform, low-strain colorscheme engineered for continuous focus

local palette = require("circadia.palette")
local M = {}

local function resolve(mode)
  if mode and palette.modes[mode] then
    return mode, palette.modes[mode]
  end
  local fallback = vim.o.background == "light" and "light_parchment" or palette.default
  return fallback, palette.modes[fallback]
end

function M.highlights(c)
  return {
    Normal = { fg = c.text_primary, bg = c.bg_canvas },
    NormalNC = { fg = c.text_primary, bg = c.bg_canvas },
    NormalFloat = { fg = c.text_primary, bg = c.bg_surface },
    FloatBorder = { fg = c.border, bg = c.bg_surface },
    FloatTitle = { fg = c.accent, bg = c.bg_surface, bold = true },
    Cursor = { fg = c.bg_canvas, bg = c.accent },
    CursorLine = { bg = c.bg_surface },
    CursorColumn = { bg = c.bg_surface },
    ColorColumn = { bg = c.bg_surface },
    CursorLineNr = { fg = c.accent, bold = true },
    LineNr = { fg = c.text_faint },
    SignColumn = { bg = c.bg_canvas },
    MatchParen = { fg = c.accent, bg = "NONE", bold = true },
    Visual = { bg = c.bg_element },
    Search = { fg = c.bg_canvas, bg = c.accent },
    IncSearch = { fg = c.bg_canvas, bg = c.number },
    CurSearch = { fg = c.bg_canvas, bg = c.number },
    StatusLine = { fg = c.text_muted, bg = c.bg_surface },
    StatusLineNC = { fg = c.text_faint, bg = c.bg_surface },
    WinBar = { fg = c.text_muted, bg = c.bg_canvas },
    WinBarNC = { fg = c.text_faint, bg = c.bg_canvas },
    TabLine = { fg = c.text_muted, bg = c.bg_surface },
    TabLineSel = { fg = c.accent, bg = c.bg_element, bold = true },
    TabLineFill = { bg = c.bg_canvas },
    VertSplit = { fg = c.border },
    WinSeparator = { fg = c.border },
    Folded = { fg = c.text_muted, bg = c.bg_surface },
    FoldColumn = { fg = c.text_faint, bg = c.bg_canvas },
    NonText = { fg = c.text_faint },
    Whitespace = { fg = c.text_faint },
    SpecialKey = { fg = c.text_faint },
    Directory = { fg = c.accent },
    Title = { fg = c.h1, bold = true },
    Question = { fg = c.accent },
    MoreMsg = { fg = c.accent },
    ModeMsg = { fg = c.text_primary, bold = true },
    ErrorMsg = { fg = c.h4 },
    WarningMsg = { fg = c.number },
    Pmenu = { fg = c.text_primary, bg = c.bg_surface },
    PmenuSel = { fg = c.text_primary, bg = c.bg_element, bold = true },
    PmenuSbar = { bg = c.bg_surface },
    PmenuThumb = { bg = c.accent },

    -- Syntax
    Comment = { fg = c.comment, italic = true },
    Keyword = { fg = c.keyword, bold = true },
    Function = { fg = c["function"] },
    Type = { fg = c.type },
    String = { fg = c.string },
    Character = { fg = c.string },
    Number = { fg = c.number },
    Float = { fg = c.number },
    Boolean = { fg = c.number },
    Identifier = { fg = c.variable },
    Statement = { fg = c.keyword },
    Conditional = { fg = c.keyword },
    Repeat = { fg = c.keyword },
    Label = { fg = c.property },
    Operator = { fg = c.keyword },
    Exception = { fg = c.keyword },
    PreProc = { fg = c.keyword },
    Include = { fg = c.keyword },
    Define = { fg = c.keyword },
    Macro = { fg = c.keyword },
    StorageClass = { fg = c.type },
    Structure = { fg = c.type },
    Typedef = { fg = c.type },
    Constant = { fg = c.number },
    Tag = { fg = c.tag },
    Delimiter = { fg = c.text_muted },
    Special = { fg = c.accent },
    SpecialComment = { fg = c.comment, italic = true },
    Underlined = { fg = c.accent, underline = true },
    Todo = { fg = c.bg_canvas, bg = c.number, bold = true },
    Error = { fg = c.h4 },

    -- Treesitter
    ["@comment"] = { link = "Comment" },
    ["@keyword"] = { link = "Keyword" },
    ["@function"] = { link = "Function" },
    ["@function.call"] = { fg = c["function"] },
    ["@function.builtin"] = { fg = c["function"] },
    ["@method"] = { fg = c["function"] },
    ["@constructor"] = { fg = c.type },
    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { fg = c.type },
    ["@string"] = { link = "String" },
    ["@string.escape"] = { fg = c.property },
    ["@number"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@variable"] = { fg = c.variable },
    ["@variable.builtin"] = { fg = c.keyword },
    ["@variable.parameter"] = { fg = c.variable },
    ["@variable.member"] = { fg = c.property },
    ["@property"] = { fg = c.property },
    ["@field"] = { fg = c.property },
    ["@attribute"] = { fg = c.property },
    ["@namespace"] = { fg = c.type },
    ["@module"] = { fg = c.type },
    ["@operator"] = { fg = c.keyword },
    ["@punctuation.delimiter"] = { fg = c.text_muted },
    ["@punctuation.bracket"] = { fg = c.text_muted },
    ["@punctuation.special"] = { fg = c.accent },
    ["@tag"] = { fg = c.tag },
    ["@tag.attribute"] = { fg = c.property },
    ["@tag.delimiter"] = { fg = c.text_muted },
    ["@markup.heading.1"] = { fg = c.h1, bold = true },
    ["@markup.heading.2"] = { fg = c.h2, bold = true },
    ["@markup.heading.3"] = { fg = c.h3, bold = true },
    ["@markup.heading.4"] = { fg = c.h4 },
    ["@markup.heading.5"] = { fg = c.h5 },
    ["@markup.heading.6"] = { fg = c.h6 },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.link.url"] = { fg = c.accent, underline = true },
    ["@markup.link.label"] = { fg = c.string },
    ["@markup.raw"] = { fg = c.string },
    ["@markup.quote"] = { fg = c.text_muted, italic = true },
    ["@markup.list"] = { fg = c.accent },
    ["@diff.plus"] = { fg = c.string },
    ["@diff.minus"] = { fg = c.h4 },

    -- Markdown headings
    markdownH1 = { fg = c.h1, bold = true },
    markdownH2 = { fg = c.h2, bold = true },
    markdownH3 = { fg = c.h3, bold = true },
    markdownH4 = { fg = c.h4 },
    markdownH5 = { fg = c.h5 },
    markdownH6 = { fg = c.h6 },

    -- Diagnostics
    DiagnosticError = { fg = c.h4 },
    DiagnosticWarn = { fg = c.number },
    DiagnosticInfo = { fg = c.keyword },
    DiagnosticHint = { fg = c.text_muted },
    DiagnosticOk = { fg = c.string },
    DiagnosticUnderlineError = { sp = c.h4, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.number, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.keyword, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.text_muted, undercurl = true },
    DiagnosticVirtualTextError = { fg = c.h4, bg = c.bg_surface },
    DiagnosticVirtualTextWarn = { fg = c.number, bg = c.bg_surface },
    DiagnosticVirtualTextInfo = { fg = c.keyword, bg = c.bg_surface },
    DiagnosticVirtualTextHint = { fg = c.text_muted, bg = c.bg_surface },

    -- LSP
    LspReferenceText = { bg = c.bg_element },
    LspReferenceRead = { bg = c.bg_element },
    LspReferenceWrite = { bg = c.bg_element },
    LspInlayHint = { fg = c.text_faint, bg = c.bg_surface },
    LspSignatureActiveParameter = { fg = c.accent, bold = true },

    -- Diff / VCS
    DiffAdd = { fg = c.string, bg = c.bg_surface },
    DiffChange = { fg = c.number, bg = c.bg_surface },
    DiffDelete = { fg = c.h4, bg = c.bg_surface },
    DiffText = { fg = c.accent, bg = c.bg_element },
    Added = { fg = c.string },
    Changed = { fg = c.number },
    Removed = { fg = c.h4 },
    GitSignsAdd = { fg = c.string },
    GitSignsChange = { fg = c.number },
    GitSignsDelete = { fg = c.h4 },

    -- Telescope
    TelescopeNormal = { fg = c.text_primary, bg = c.bg_surface },
    TelescopeBorder = { fg = c.border, bg = c.bg_surface },
    TelescopeTitle = { fg = c.accent, bold = true },
    TelescopeSelection = { bg = c.bg_element },
    TelescopeMatching = { fg = c.accent, bold = true },
  }
end

function M.load(mode)
  local name, c = resolve(mode)

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = c.background
  vim.g.colors_name = "circadia"
  vim.g.circadia_mode = name

  for group, hl in pairs(M.highlights(c)) do
    vim.api.nvim_set_hl(0, group, hl)
  end

  vim.g.terminal_color_0 = c.bg_element
  vim.g.terminal_color_1 = c.h4
  vim.g.terminal_color_2 = c.string
  vim.g.terminal_color_3 = c.number
  vim.g.terminal_color_4 = c["function"]
  vim.g.terminal_color_5 = c.keyword
  vim.g.terminal_color_6 = c.type
  vim.g.terminal_color_7 = c.text_primary
  vim.g.terminal_color_8 = c.text_faint
  vim.g.terminal_color_9 = c.h3
  vim.g.terminal_color_10 = c.string
  vim.g.terminal_color_11 = c.h1
  vim.g.terminal_color_12 = c["function"]
  vim.g.terminal_color_13 = c.keyword
  vim.g.terminal_color_14 = c.type
  vim.g.terminal_color_15 = c.text_primary
end

-- Optional; :colorscheme circadia works without it.
function M.setup(opts)
  M.load((opts or {}).mode)
end

return M
