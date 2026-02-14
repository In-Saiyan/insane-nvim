local M = {}

-- UI Colors (Base 30)
M.base_30 = {
  white = "#f8f8f2",
  black = "#111111",       -- Deep Charcoal Background
  darker_black = "#0e0e0e",
  black2 = "#141414",
  one_bg = "#161616",
  one_bg2 = "#3E4451",     -- [FIX] Much brighter Selection/Active color
  one_bg3 = "#2a2a2a",
  grey = "#787e87",        -- Comments
  grey_fg = "#787e87",
  grey_fg2 = "#656a72",
  light_grey = "#565c64",  -- Line Numbers
  red = "#EF596F",         -- Variables
  baby_pink = "#D55FDE",   -- Directives
  pink = "#F92672",        -- Keywords
  line = "#303030",        -- [FIX] Visible Indent/Cursor Line (was too dark)
  green = "#A6E22E",       -- Functions
  vibrant_green = "#A6E22E",
  nord_blue = "#66D9EF",   -- Types
  blue = "#66D9EF",
  seablue = "#66D9EF",
  yellow = "#E6DB74",      -- Strings
  sun = "#E6DB74",
  purple = "#AE81FF",      -- Numbers
  dark_purple = "#D55FDE",
  teal = "#66D9EF",
  orange = "#FD971F",      -- Parameters
  cyan = "#66D9EF",
  statusline_bg = "#111111",
  lightbg = "#202020",
  -- pmenu_bg = "#111111",
  pmenu_bg = "#3F3F3F",
  folder_bg = "#A6E22E",
}

-- Syntax Colors (Base 16)
M.base_16 = {
  base00 = "#111111", -- Background
  base01 = "#161616", -- Lighter BG
  base02 = "#3E4451", -- [FIX] Selection Background (Slate Blue - High Visibility)
  base03 = "#787e87", -- Comments
  base04 = "#565c64", -- Line Nrs
  base05 = "#f8f8f2", -- Foreground
  base06 = "#f8f8f2",
  base07 = "#f8f8f2",
  base08 = "#EF596F", -- Variables (Red)
  base09 = "#AE81FF", -- Numbers (Purple)
  base0A = "#E6DB74", -- Classes/Strings (Yellow)
  base0B = "#E6DB74", -- Strings (Yellow)
  base0C = "#66D9EF", -- Types (Cyan)
  base0D = "#A6E22E", -- Functions (Green)
  base0E = "#F92672", -- Keywords (Pink)
  base0F = "#FD971F", -- Parameters (Orange)
}

-- Polish: Rainbow Parentheses, Semantic Overrides & UI Polish
M.polish_hl = {
  -- Rainbow Delimiters
  defaults = {
    RainbowDelimiterYellow = { fg = "#E6DB74" },
    RainbowDelimiterViolet = { fg = "#AE81FF" },
    RainbowDelimiterBlue   = { fg = "#66D9EF" },
    RainbowDelimiterRed    = { fg = "#EF596F" },
    RainbowDelimiterGreen  = { fg = "#A6E22E" },
    RainbowDelimiterOrange = { fg = "#FD971F" },
    RainbowDelimiterCyan   = { fg = "#66D9EF" },
  },

  treesitter = {
    -- 1. [FIX] FORCE VISUAL MODE VISIBILITY
    Visual = { bg = "#3E4451" }, -- Explicit Visual Selection Color

    -- 2. [FIX] FORCE INDENT LINE VISIBILITY
    IblIndent = { fg = "#303030" },  -- Visible grey for indent lines
    IblScope = { fg = "#656a72" },   -- Brighter grey for the active scope line

    -- 3. MACROS & FUNCTIONS -> GREEN
    ["@lsp.type.macro"] = { fg = "#A6E22E" },
    ["@lsp.type.function"] = { fg = "#A6E22E" },
    ["@function.macro"] = { fg = "#A6E22E" },
    ["@macro"] = { fg = "#A6E22E" },
    ["@function"] = { fg = "#A6E22E" },
    ["@function.call"] = { fg = "#A6E22E" },

    -- 4. DIRECTIVES -> PURPLE
    ["@keyword.directive"] = { fg = "#D55FDE" },
    ["@keyword.directive.define"] = { fg = "#D55FDE" },

    -- 5. VARIABLES -> RED
    ["@variable"] = { fg = "#EF596F" },
    ["@variable.member"] = { fg = "#EF596F" },
    ["@property"] = { fg = "#EF596F" },

    -- ["@type"] = { fg = "#E6DB74" },
    ["@type"] = { fg = "#A6E22E" },
    -- 6. TYPES -> CYAN, CLASSES -> YELLOW
    ["@type.builtin"] = { fg = "#66D9EF", italic = true },

    ["@constructor"] = { fg = "#66D9EF" },

    -- 7. STRINGS -> YELLOW
    ["@string"] = { fg = "#E6DB74" },

    -- 8. NUMBERS/CONSTANTS -> PURPLE
    ["@number"] = { fg = "#AE81FF" },
    ["@boolean"] = { fg = "#AE81FF" },
    ["@constant"] = { fg = "#AE81FF" },

    -- 9. PARAMETERS -> ORANGE
    ["@variable.parameter"] = { fg = "#FD971F", italic = true },
    ["@parameter"] = { fg = "#FD971F", italic = true },

    -- 10. KEYWORDS -> PINK
    ["@keyword"] = { fg = "#F92672", italic = true },
    ["@keyword.function"] = { fg = "#F92672", italic = true },
    ["@keyword.operator"] = { fg = "#F92672" },

    ["@keyword.repeat"] = { fg = "#D55FDE", italic = true }, -- for, while, repeat
    ["@keyword.conditional"] = { fg = "#D55FDE", italic = true }, -- if, else (keeps these pink)

    -- 11. VISIBILITY FIXES (Cool Greys)
    ["@comment"] = { fg = "#787e87", italic = true },
    LineNr = { fg = "#565c64" },
    CursorLineNr = { fg = "#f8f8f2", bold = true },
    Comment = { fg = "#787e87", italic = true },

    -- LSP Semantic Tokens (Force consistency)
    ["@lsp.type.type"] = { fg = "#66D9EF" },
    ["@lsp.type.class"] = { fg = "#66D9EF" },
    ["@lsp.type.enum"] = { fg = "#66D9EF" },
    ["@lsp.type.primitive"] = { fg = "#66D9EF" },
  },
}

M.type = "dark"

return M
