-- Harmony Neovim Theme
-- A minimal dark colorscheme with carefully selected colors for optimal readability

local colors = {
  -- Dark mode (primary)
  background = "#212121",
  currentLine = "#252525",
  selection = "#303030",
  foreground = "#e0e0e0",
  comment = "#6a6a6a",
  primary = "#fab283",   -- Orange/gold
  secondary = "#5c9cf5", -- Blue
  accent = "#9d7cd8",    -- Purple
  red = "#e06c75",       -- Error red
  orange = "#f5a742",    -- Warning orange
  green = "#7fd88f",     -- Success green
  cyan = "#56b6c2",      -- Info cyan
  yellow = "#e5c07b",    -- Emphasized text
  border = "#4b4c5c",    -- Border color
  darker = "#121212",    -- Darker background
}

vim.g.colors_name = "harmony"

local theme = {}

-- UI Colors
theme.Normal = { fg = colors.foreground, bg = colors.darker }
theme.NormalFloat = { fg = colors.foreground, bg = colors.currentLine }

-- Editor UI
theme.LineNr = { fg = colors.comment }
theme.CursorLineNr = { fg = colors.primary, bold = true }
theme.CursorLine = { bg = colors.currentLine }
theme.ColorColumn = { bg = colors.currentLine }
theme.VertSplit = { fg = colors.border }
theme.StatusLine = { fg = colors.foreground, bg = colors.currentLine }
theme.StatusLineNC = { fg = colors.comment, bg = colors.currentLine }
theme.Folded = { fg = colors.comment, bg = colors.currentLine }

-- Search and Visual
theme.Search = { fg = colors.background, bg = colors.yellow }
theme.IncSearch = { fg = colors.background, bg = colors.primary }
theme.Visual = { bg = colors.selection }
theme.VisualNOS = { bg = colors.selection }

-- Menu and Completion
theme.Pmenu = { fg = colors.foreground, bg = colors.currentLine }
theme.PmenuSel = { fg = colors.background, bg = colors.primary }
theme.PmenuSbar = { bg = colors.currentLine }
theme.PmenuThumb = { bg = colors.border }

-- Syntax Highlighting
theme.Comment = { fg = colors.comment, italic = true }
theme.Keyword = { fg = colors.secondary }
theme.Function = { fg = colors.primary }
theme.Variable = { fg = colors.red }
theme.String = { fg = colors.green }
theme.Number = { fg = colors.accent }
theme.Type = { fg = colors.yellow }
theme.Operator = { fg = colors.cyan }
theme.Punctuation = { fg = colors.foreground }

-- Semantic tokens
theme.Identifier = { fg = colors.foreground }
theme.Constant = { fg = colors.accent }
theme.Statement = { fg = colors.secondary }
theme.PreProc = { fg = colors.secondary }
theme.Special = { fg = colors.orange }

-- HTML/XML
theme.htmlTag = { fg = colors.primary }
theme.htmlTagName = { fg = colors.primary }
theme.htmlArg = { fg = colors.yellow }
theme.htmlString = { fg = colors.green }

-- Markdown
theme.markdownH1 = { fg = colors.secondary, bold = true }
theme.markdownH2 = { fg = colors.secondary, bold = true }
theme.markdownH3 = { fg = colors.secondary, bold = true }
theme.markdownLink = { fg = colors.primary, underline = true }
theme.markdownCode = { fg = colors.green }
theme.markdownCodeBlock = { fg = colors.foreground, bg = colors.currentLine }
theme.markdownBlockQuote = { fg = colors.yellow }
theme.markdownListMarker = { fg = colors.primary }
theme.markdownEmphasis = { fg = colors.yellow, italic = true }
theme.markdownStrong = { fg = colors.accent, bold = true }

-- Diagnostics
theme.DiagnosticError = { fg = colors.red }
theme.DiagnosticWarn = { fg = colors.orange }
theme.DiagnosticInfo = { fg = colors.cyan }
theme.DiagnosticHint = { fg = colors.cyan }
theme.DiagnosticOk = { fg = colors.green }

theme.DiagnosticUnderlineError = { sp = colors.red, undercurl = true }
theme.DiagnosticUnderlineWarn = { sp = colors.orange, undercurl = true }
theme.DiagnosticUnderlineInfo = { sp = colors.cyan, undercurl = true }
theme.DiagnosticUnderlineHint = { sp = colors.cyan, undercurl = true }
theme.DiagnosticUnderlineOk = { sp = colors.green, undercurl = true }

-- Diff
theme.DiffAdd = { fg = colors.green, bg = "#303A30" }
theme.DiffChange = { fg = colors.yellow, bg = colors.currentLine }
theme.DiffDelete = { fg = colors.red, bg = "#3A3030" }
theme.DiffText = { fg = colors.background, bg = colors.green }

-- Git signs
theme.GitSignsAdd = { fg = colors.green }
theme.GitSignsChange = { fg = colors.yellow }
theme.GitSignsDelete = { fg = colors.red }

-- Errors and Warnings
theme.ErrorMsg = { fg = colors.red, bold = true }
theme.WarningMsg = { fg = colors.orange, bold = true }
theme.MoreMsg = { fg = colors.green }
theme.Question = { fg = colors.primary }

-- Cursor
theme.Cursor = { reverse = true }
theme.CursorColumn = { bg = colors.currentLine }

-- UI Elements
theme.FloatBorder = { fg = colors.border }
theme.FloatTitle = { fg = colors.primary, bold = true }

-- mini.pick
theme.MiniPickBorder = { fg = colors.border }
theme.MiniPickBorderBusy = { fg = colors.orange }
theme.MiniPickBorderText = { fg = colors.comment }
theme.MiniPickCursor = { reverse = true }
theme.MiniPickHeader = { fg = colors.secondary, bold = true }
theme.MiniPickIconDirectory = { fg = colors.secondary }
theme.MiniPickIconFile = { fg = colors.foreground }
theme.MiniPickMatchCurrent = { fg = colors.foreground, bg = colors.selection, bold = true }
theme.MiniPickMatchMarked = { fg = colors.background, bg = colors.yellow, bold = true }
theme.MiniPickMatchRanges = { fg = colors.yellow, bold = true }
theme.MiniPickNormal = { fg = colors.foreground, bg = colors.darker }
theme.MiniPickPreviewLine = { bg = colors.selection }
theme.MiniPickPreviewRegion = { bg = colors.selection }
theme.MiniPickPrompt = { fg = colors.primary, bold = true }
theme.MiniPickPromptCaret = { fg = colors.primary }
theme.MiniPickPromptPrefix = { fg = colors.comment }

-- Apply theme
for group, hl in pairs(theme) do
  vim.api.nvim_set_hl(0, group, hl)
end
