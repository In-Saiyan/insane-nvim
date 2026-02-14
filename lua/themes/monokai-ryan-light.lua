local M = {}

-- UI Colors (Light Version - High Contrast)
M.base_30 = {
  white = "#111111",         -- Text is now dark (Carbon Black)
  black = "#fdfdfd",         -- Paper white background (not blinding pure white)
  darker_black = "#f5f5f5",  -- Slightly darker BG for contrast
  black2 = "#eeeeee",
  one_bg = "#e8e8e8",
  one_bg2 = "#bcd5e0",       -- [FIX] Soft Sky Blue for Selection (High Visibility)
  one_bg3 = "#e0e0e0",
  grey = "#8a9199",          -- Saturated grey for comments
  grey_fg = "#5c6370",
  grey_fg2 = "#4b5263",
  light_grey = "#a0a0a0",    -- Line Numbers
  red = "#d0102a",           -- Deep Vibrant Red (Variables)
  baby_pink = "#a31db1",     -- Deep Magenta (Directives)
  pink = "#d33682",          -- Strong Pink (Keywords)
  line = "#e0e0e0",          -- Visible Indent/Cursor Line
  green = "#529100",         -- Forest Green (Functions) - Darkened for readability
  vibrant_green = "#529100",
  nord_blue = "#007acc",     -- Royal Blue (Types)
  blue = "#007acc",
  seablue = "#007acc",
  yellow = "#9c7000",        -- Dark Amber/Gold (Strings)
  sun = "#9c7000",
  purple = "#7c4dff",        -- Deep Purple (Numbers)
  dark_purple = "#a31db1",
  teal = "#008080",
  orange = "#c35e00",        -- Burnt Orange (Parameters)
  cyan = "#007694",
  statusline_bg = "#f5f5f5",
  lightbg = "#e8e8e8",
  pmenu_bg = "#eeeeee",
  folder_bg = "#529100",
}

-- Syntax Colors (Base 16 Light)
M.base_16 = {
  base00 = "#fdfdfd", -- Background
  base01 = "#f5f5f5", -- Lighter BG
  base02 = "#bcd5e0", -- Selection Background
  base03 = "#8a9199", -- Comments
  base04 = "#a0a0a0", -- Line Nrs
  base05 = "#222222", -- Foreground (Carbon Grey - easier on eyes than #000)
  base06 = "#111111",
  base07 = "#000000",
  base08 = "#d0102a", -- Variables
  base09 = "#7c4dff", -- Numbers
  base0A = "#9c7000", -- Classes/Strings
  base0B = "#9c7000", -- Strings
  base0C = "#007694", -- Types
  base0D = "#529100", -- Functions
  base0E = "#d33682", -- Keywords
  base0F = "#c35e00", -- Parameters
}

-- Polish: Rainbow Parentheses & Light Mode Overrides
M.polish_hl = {
  defaults = {
    RainbowDelimiterYellow = { fg = "#9c7000" },
    RainbowDelimiterViolet = { fg = "#7c4dff" },
    RainbowDelimiterBlue   = { fg = "#007acc" },
    RainbowDelimiterRed    = { fg = "#d0102a" },
    RainbowDelimiterGreen  = { fg = "#529100" },
    RainbowDelimiterOrange = { fg = "#c35e00" },
    RainbowDelimiterCyan   = { fg = "#007694" },
  },

  treesitter = {
    -- 1. [FIX] VISUAL SELECTION
    Visual = { bg = "#bcd5e0" },

    -- 2. [FIX] INDENT LINES
    IblIndent = { fg = "#e0e0e0" },
    IblScope = { fg = "#a0a0a0" },

    -- 3. MACROS & FUNCTIONS -> FOREST GREEN
    ["@lsp.type.macro"] = { fg = "#529100", bold = true },
    ["@lsp.type.function"] = { fg = "#529100" },
    ["@function"] = { fg = "#529100" },
    ["@function.call"] = { fg = "#529100" },
    ["@function.macro"] = { fg = "#529100" },

    -- 4. DIRECTIVES -> PURPLE/MAGENTA
    ["@keyword.directive"] = { fg = "#a31db1" },
    ["@keyword.directive.define"] = { fg = "#a31db1" },

    -- 5. VARIABLES -> RED & DARK GREY
    -- Note: Standard variables are often better as dark grey in light themes to prevent "fruit salad" look
    ["@variable"] = { fg = "#222222" },
    ["@variable.member"] = { fg = "#d0102a" },
    ["@property"] = { fg = "#d0102a" },

    -- 6. TYPES -> BLUE, CLASSES -> GOLD
    ["@type.builtin"] = { fg = "#007acc", italic = true },
    ["@type"] = { fg = "#9c7000" },
    ["@constructor"] = { fg = "#9c7000" },

    -- 7. STRINGS -> GOLDEN BROWN
    ["@string"] = { fg = "#9c7000" },

    -- 8. NUMBERS -> VIOLET
    ["@number"] = { fg = "#7c4dff" },
    ["@boolean"] = { fg = "#7c4dff", bold = true },
    ["@constant"] = { fg = "#7c4dff" },

    -- 9. PARAMETERS -> BURNT ORANGE
    ["@variable.parameter"] = { fg = "#c35e00", italic = true },
    ["@parameter"] = { fg = "#c35e00", italic = true },

    -- 10. KEYWORDS -> BOLD PINK
    -- Added bold to keywords so they stand out against white
    ["@keyword"] = { fg = "#d33682", italic = true, bold = true },
    ["@keyword.function"] = { fg = "#d33682", italic = true, bold = true },
    ["@keyword.operator"] = { fg = "#d33682" },

    -- 11. UI FIXES
    ["@comment"] = { fg = "#8a9199", italic = true },
    LineNr = { fg = "#a0a0a0" },
    CursorLineNr = { fg = "#111111", bold = true },
    CursorLine = { bg = "#f2f2f2" }, -- Subtle highlight for current line
    Comment = { fg = "#8a9199", italic = true },
  },
}

M.type = "light"

return M
